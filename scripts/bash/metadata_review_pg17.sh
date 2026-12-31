#!/usr/bin/env bash
# Shared private PostgreSQL provisioning for the metadata review entry points.
prepare_metadata_pg17() {
    scratch=${1:?Provide a new scratch directory}
    test ! -e "$scratch"
    mkdir -p "$scratch/packages" "$scratch/root"
    if [[ ${2:-} == socket ]]; then mkdir "$scratch/socket"; fi
    scratch=$(realpath "$scratch")
    local base=https://deb.debian.org/debian/pool/main/p/postgresql-17 package filename
    for package in postgresql-17 postgresql-client-17; do
        filename="${package}_17.12-0+deb13u1_amd64.deb"
        curl -fsSL --retry 2 "$base/$filename" -o "$scratch/packages/$filename"
        dpkg-deb -x "$scratch/packages/$filename" "$scratch/root"
    done
    bin="$scratch/root/usr/lib/postgresql/17/bin"
    local share="$scratch/root/usr/share/postgresql/17"
    export LD_LIBRARY_PATH="$scratch/root/usr/lib/x86_64-linux-gnu:${LD_LIBRARY_PATH:-}"
    (cd "$repo/dump" && sha256sum -c agregation-reviewed-2310.dump.sha256)
    "$bin/initdb" -D "$scratch/cluster" -L "$share" --locale=C.utf8 --auth=trust
}
