#!/usr/bin/env bash
# Provision PostgreSQL 17 in a private scratch directory and inspect the validated 330 dump.
set -euo pipefail
umask 077
cd "$(dirname "$0")/../.."
out=$(realpath -m "${1:?new review directory}")
mkdir "$out"
log=logs/metadata/331_execution.md
printf '\n- %s UTC — `%s %q` started on isolated checkpoint 330, base %s.\n' "$(date -u '+%F %T')" "$0" "$out" "$(git rev-parse HEAD)" >> "$log"
started=no
trap 'rc=$?; if [[ $started == yes ]]; then "$pg/pg_ctl" -D "$out/cluster" -m fast -w stop || rc=1; fi; printf -- "- %s UTC — review exit %s. Reports retained in isolated scratch.\n" "$(date -u "+%F %T")" "$rc" >> "$log"; exit "$rc"' EXIT
mkdir "$out/packages" "$out/root"
for package in postgresql-17 postgresql-client-17; do
  file="${package}_17.12-0+deb13u1_amd64.deb"
  curl -fsSL --retry 2 "https://deb.debian.org/debian/pool/main/p/postgresql-17/$file" -o "$out/packages/$file"
  dpkg-deb -x "$out/packages/$file" "$out/root"
done
pg="$out/root/usr/lib/postgresql/17/bin"
export LD_LIBRARY_PATH="$out/root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
unset PGHOSTADDR PGDATABASE PGSERVICE PGSERVICEFILE PGOPTIONS PGPASSWORD PGDATA
export PGHOST=127.0.0.1 PGPORT=55451 PGUSER=postgres PGTZ=UTC LC_ALL=C
name=agregation-enriched-2320-330
(cd dump && sha256sum -c "$name.dump.sha256")
"$pg/postgres" --version | tee "$out/version.txt" | grep ' 17\.'
password=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
"$pg/initdb" -D "$out/cluster" -L "$out/root/usr/share/postgresql/17" -U postgres --locale=C.utf8 --auth=scram-sha-256 --pwfile=/dev/stdin <<< "$password" > "$out/init.log"
"$pg/pg_ctl" -D "$out/cluster" -l "$out/server.log" -o "-h 127.0.0.1 -k '' -p $PGPORT -c jit=off" -w start
started=yes
export PGPASSWORD="$password"
"$pg/createdb" -T template0 review331
"$pg/pg_restore" -1 --no-owner --no-acl -d review331 "dump/$name.dump"
"$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d review331 -f sql/diagnostics/reviewed_catalogue_fingerprints.sql | cmp "dump/$name.fingerprints.txt" -
"$pg/psql" -XqAt -v ON_ERROR_STOP=1 -d review331 -f scripts/tests/331_review.sql > "$out/candidates.csv"
printf -- '- 330 SHA-256 and 23 fingerprints matched; candidate CSV exported.\n' >> "$log"
