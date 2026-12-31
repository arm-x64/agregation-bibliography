#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" inspected
if [[ ${2:-} == apply ]]; then
    apply_credit_batch repaired_check 11_credits35 remaining "$3"
fi
