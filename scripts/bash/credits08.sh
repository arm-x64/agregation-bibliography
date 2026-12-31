#!/usr/bin/env bash
source "$(dirname "$0")/author_session.sh" || exit 1
start_author_cluster "$1" inspected
if [[ ${2:-} == apply ]]; then
    apply_credit_batch credits11_check 14_credits08 open_credit_evidence "$3"
fi
