#!/usr/bin/env bash
# Copy reachable history into this checkout, avoiding deep alternates in temporary test clones.
set -euo pipefail
cd "$(dirname "$0")/../.."
git repack -a
git cat-file -e '47fabcf581330d55361afff6aa2cf7fbe3b4755a^{tree}'
