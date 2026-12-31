#!/usr/bin/env bash
# Shared preflight, private per-run journal and delivery for metadata exports.
start_checkpoint_export() {
    local step=$1 heading=$2 strict_args=$3
    success_message=$4
    shift 4
    umask 077
    cd "$(dirname "$0")/../.."
    scratch=$(mktemp -d "/tmp/catalogue${step}.XXXXXXXX")
    echo "Private work directory: $scratch"
    log="logs/metadata/${step}_export_${scratch##*.}.md"
    started=no
    phase=preflight
    (set -o noclobber; printf '# %s UTC — %s\n\n' "$(date -u '+%F %T')" "$heading" > "$log")
    {
        printf -- '- Isolated PostgreSQL test, base %s. Command: `bash scripts/bash/export_metadata_checkpoint_%s.sh' "$(git rev-parse HEAD)" "$step"
        for arg in "$@"; do printf ' %q' "$arg"; done
        printf '`. Private reports in %s.\n' "$scratch"
    } >> "$log"
    trap finish_checkpoint_export EXIT
    pg=$(realpath "${1:?PostgreSQL 17 bin directory}")
    out=${2:?New output directory relative to repository root or absolute}
    [[ $strict_args == no || $# == 2 ]]
    [[ ! -e $out && ! -L $out && $EUID != 0 ]]
    local tool
    for tool in initdb postgres pg_ctl createdb pg_restore psql pg_dump; do
        version=$("$pg/$tool" --version)
        [[ $version == *" 17."* ]]
    done
}

finish_checkpoint_export() {
    local rc=$? result
    trap - EXIT
    if [[ $started == yes ]]; then
        "$pg/pg_ctl" -D "$scratch/cluster" -m fast -w stop || rc=1
    fi
    if (( rc == 0 )); then
        result="$success_message $digest"
    else
        result="FAILURE (exit $rc) during $phase. No release. Inspect private logs in $scratch."
    fi
    printf -- '- %s UTC — %s\n' "$(date -u '+%F %T')" "$result" >> "$log"
    exit "$rc"
}

deliver_checkpoint() {
    local source=$1 archive=$2
    shift 2
    mkdir -- "$out"
    cp -- "$source/$archive" "$source/$archive.sha256" "$@" "$out/"
    (cd -- "$out" && sha256sum -c "$archive.sha256")
    digest=$(cat "$out/$archive.sha256")
}
