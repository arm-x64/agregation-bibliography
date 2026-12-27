#!/usr/bin/env bash
source "$(dirname "$0")/review_session.sh" || exit 1
review_merge 32_arnaudies_bilineaire "$@"
