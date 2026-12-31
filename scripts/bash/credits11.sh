#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" inspected
if [[ ${2:-} == apply ]]; then
    apply_credit_batch credits17_check 13_credits11 remaining "$3"
fi
