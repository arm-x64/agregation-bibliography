#!/usr/bin/env bash
source "$(dirname "$0")/review_session.sh" || exit 1
rebuild_from_reviewed_archive "$1" "$2" "$3" 172_fresnel
"${PSQL[@]}" -At -f sql/diagnostics/inspect_173_fuhrmann.sql
