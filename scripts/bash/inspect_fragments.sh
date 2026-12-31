#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" fragments
psql -X -At -v ON_ERROR_STOP=1 -f sql/diagnostics/fragments.sql
