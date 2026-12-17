#!/bin/sh
set -eu

# Starts the INN 2 demo peer that the innbbsd bridge talks to.
#
# The bootstrap below follows init_inn_files() in the inn2 package's own postinst,
# because a container never runs it: apt installs the binaries and the empty
# /var/{lib,spool,log}/news tree, but the active file, the history database and the
# log files only appear once the maintainer script runs on a real system.

NEWS_BIN=/usr/lib/news/bin
NEWS_DB=/var/lib/news
NEWS_LOG=/var/log/news

# Must equal innd_conf.newsgroup for SID 2 in sql/db_import.sql and the site
# pattern in conf/inn2/newsfeeds.
GROUP=${INN2_GROUP:-cn.bbs.test}
# Seconds between nntpsend runs. The INN default is a 30 minute cron job, far too
# slow to show a round trip in the demo.
FEED_INTERVAL=${INN2_FEED_INTERVAL:-10}

as_news() {
	su news -s /bin/sh -c "$1"
}

bootstrap() {
	mkdir -p /run/news "$NEWS_LOG/OLD" "$NEWS_LOG/path"
	chown news:news /run/news

	cd "$NEWS_DB"
	for file in active newsgroups; do
		if [ ! -f "$file" ]; then
			install -m 644 -o news -g news /usr/lib/news/examples/"$file" .
		fi
	done

	# storeonxref needs the group in the active file before innd will store an
	# article for it; the fourth field is "y" so a posting is not rejected as
	# moderated.
	if ! grep -q "^$GROUP " active; then
		printf '%s 0000000000 0000000000 y\n' "$GROUP" >>active
		chmod 644 active
		chown news:news active
	fi

	if [ ! -f history.dir ]; then
		"$NEWS_BIN/makehistory"
		"$NEWS_BIN/makedbz" -i -o -s 300000
		chown news:news history*
		chmod 664 history*
	fi

	[ -f active.times ] || touch active.times
	[ -f .news.daily ] || touch .news.daily
	chown news:news active.times .news.daily

	cd "$NEWS_LOG"
	[ -f news.notice ] || touch news.crit news.err news.notice
	chown news:news . OLD path news.crit news.err news.notice
}

wait_for_innd() {
	# "ctlinnd mode" is the only query that needs no argument (status takes an
	# interval and answers "Wrong number of arguments", which is a usage failure,
	# not a readiness signal). Poll it instead of sleeping a fixed amount.
	i=0
	while [ "$i" -lt 60 ]; do
		if ! kill -0 "$innd_pid" 2>/dev/null; then
			echo "innd exited before it became ready" >&2
			return 1
		fi
		if as_news "$NEWS_BIN/ctlinnd -t 2 mode" >/dev/null 2>&1; then
			return 0
		fi
		i=$((i + 1))
		sleep 0.5
	done
	return 1
}

shutdown() {
	trap '' TERM INT
	as_news "$NEWS_BIN/ctlinnd -t 10 kill 'inn2 container stopping'" >/dev/null 2>&1 || true
	wait "$innd_pid" 2>/dev/null || true
	exit 0
}

bootstrap

# innd is started from a defined directory: bootstrap leaves the cwd inside
# /var/log/news, and any relative path in its own bookkeeping would land there.
cd /

# -f keeps innd in the foreground (it would otherwise fork and detach), so the
# container's PID 1 stays the supervisor instead of losing track of the daemon.
as_news "$NEWS_BIN/innd -f" &
innd_pid=$!
trap shutdown TERM INT

if ! wait_for_innd; then
	# Exiting here is the shutdown: PID 1 leaving stops the container and takes the
	# orphaned innd with it, whereas killing su would leave innd running unattended.
	echo "inn2 failed to start; see the lines above" >&2
	exit 1
fi

echo "inn2 ready: innd pid $innd_pid, feeding $GROUP to site innbbsd every ${FEED_INTERVAL}s"

# nntpsend reads /etc/news/nntpsend.ctl and runs innxmit per site; -d sends the
# protocol transaction to stdout instead of pathlog/nntpsend.log so that
# "docker logs" shows the CHECK/TAKETHIS exchange with the bridge.
#
# Split into one second slices so a signal is handled and an unexpected innd exit
# noticed without waiting out the whole interval.
while kill -0 "$innd_pid" 2>/dev/null; do
	n=0
	while [ "$n" -lt "$FEED_INTERVAL" ] && kill -0 "$innd_pid" 2>/dev/null; do
		sleep 1
		n=$((n + 1))
	done
	[ "$n" -lt "$FEED_INTERVAL" ] && continue
	kill -0 "$innd_pid" 2>/dev/null || break
	as_news "$NEWS_BIN/nntpsend -d" || true
done

wait "$innd_pid"
