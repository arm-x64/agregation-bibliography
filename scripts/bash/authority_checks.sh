#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" inspected
if [[ ${2:-} == apply ]]; then
    apply_credit_batch credits08_check 15_authority_checks authority_queue "$3"
fi
