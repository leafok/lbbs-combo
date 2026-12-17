# nntpsend.ctl(5): one line per site, "site:host:truncation:innxmit flags".
# The truncation field is empty so the batch file is never head-truncated.
#
# The site name has to match the newsfeeds entry. 172.30.100.2 is the fixed
# address docker-compose.yml gives the innbbsd service on the news-net network,
# and -P 7777 is its innd_port (innbbsd's compiled default, include/bbs.h).
#   -s  negotiate streaming mode, i.e. MODE STREAM + CHECK/IHAVE, which is all the
#       bridge's passive listener speaks; POST gets "500 What?" there.
#   -c  in streaming mode, CHECK each Message-ID first so a duplicate is answered
#       438 and never re-sent as a body (measured against the bridge: 438 for an
#       already ingested Message-ID, 238 for an unseen one). innxmit(8) drops these
#       queries after a run of accepted articles, so a single-article batch goes
#       straight to IHAVE.
#   -t 10  give up connecting quickly instead of the default 180 s, so a stopped
#       bridge does not stall the loop that feeds every other site.
innbbsd:172.30.100.2::-P 7777 -s -c -t 10
