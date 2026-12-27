#!/usr/bin/env sh
set -eu
DB="${1:?sqlite db path required}"
printf "service\tlock_hash\tstatus\n"
sqlite3 -separator "$(printf '\t')" "$DB" \
  "SELECT service, lock_hash, status FROM locks ORDER BY service;"
nginx -t >/dev/null 2>&1 && printf "nginx\tconfig\tok\n" || printf "nginx\tconfig\tfail\n"