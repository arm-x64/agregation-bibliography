#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" inspected
if [[ ${2:-} == apply ]]; then
    apply_credit_batch credits35_check 12_credits17 remaining "$3"
fi
