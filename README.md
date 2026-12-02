# LBBS-combo - Combination of all LeafOK BBS components

Chinese version of README.md is located at [README.zh_CN.md](README.zh_CN.md)

## Introduction

This package provides a pre-configured Docker-based running environment of LeafOK BBS, including both web version and telnet version, for testing or demo purposes.

## Installation

### Specify platforms of building targets and runtime version

Both variables are optional; the values below are used as defaults when they are not set.
When building on a non-amd64 host, set `RUN_PLATFORM` (and optionally `DOCKERHUB_PLATFORMS`)
to the platform of that host.
```bash
export DOCKERHUB_PLATFORMS="linux/amd64"
export RUN_PLATFORM="linux/amd64"
```

### Option 1: Build from source
```bash
sh -x build.sh
```

### Option 2: Pull Docker image
```bash
docker compose pull
```

### Start the application
```bash
docker compose up -d
```

## Usage

| Service    | Endpoint                      |
| ---------- | ----------------------------- |
| Web (HTTP) | <http://localhost:8080/bbs>   |
| SSH        | `ssh -p 2322 sysop@localhost` |
| Telnet     | `telnet localhost 2323`       |

The database is pre-loaded with sample data. The test account is `sysop` with the
temporary password `3anzHaNg`, which must be changed upon the first login.
Anonymous access is available with the user name `guest` on SSH and Telnet.
No articles are pre-loaded, so the Solr index stays empty until an article is
posted and exported.

### Update Solr data from database, on demand or periodically
```bash
docker compose exec php /usr/local/bin/export_xml_to_solr.sh
```

### Stop the application
```bash
docker compose down
```

### Stop the application and remove all persistent data
```bash
docker compose down -v
```

## Upgrade

`sql/db_import.sql` only initializes an empty `mysql-data` volume, so an existing
database keeps its old schema. The web listing now expects the composite indexes
below and one query selects `FORCE INDEX (bbs_mixed)`, so an un-migrated database
fails the reply listing with `Key 'bbs_mixed' doesn't exist`. Apply the change
online instead:

```bash
docker compose exec -T mysql sh -c 'mysql -u lbbs -p"$MYSQL_PASSWORD" lbbs' <<'SQL'
ALTER TABLE `bbs`
  ADD INDEX `bbs_list` (`SID`, `TID`, `ontop` DESC, `sub_dt` DESC),
  ADD INDEX `bbs_recent` (`SID`, `sub_dt`),
  ADD INDEX `bbs_mixed` (`SID`, `ontop` DESC, `sub_dt` DESC),
  DROP INDEX `SID`,
  ALGORITHM = INPLACE, LOCK = NONE;
SQL
```

The application under `/var/www/html` is stored in the shared `www-data` volume,
which Docker seeds from the image only when the volume is created. Rebuilding or
pulling an image therefore leaves an existing volume running the old code. To
refresh it, with the loss of uploaded files and cached pages held in that volume:

```bash
docker compose down
docker volume rm lbbs-combo_www-data
docker compose up -d
```

The terminal server has no such caveat: `/usr/local/lbbs/bin/bbsd` comes from the
image alone, so rebuilding it is enough to upgrade.

```bash
docker compose build bbsd-prepare
docker compose up -d --force-recreate bbsd
```

## Copyright

Copyright (C) 2001-2026 Leaflet <leaflet@leafok.com>

## License

This program is free software; you can redistribute it and/or modify it under the terms of the [GNU General Public License](LICENSE) as published by the Free Software Foundation; either version 3 of the License, or (at your option) any later version.
