#!/usr/bin/env bash
#
# Normalize file modification times so that files regenerated on every build
# (initramfs, caches, configs written by modules...) produce identical layers
# when their content did not change. Without this, chunkah emits new layer
# digests for them on every build and clients re-download them.
# See: https://github.com/coreos/chunkah/issues/160
# Same approach as Bazzite's build_files/reset-mtimes.sh.
#
# Must run as the LAST module in the recipe.
set -xeuo pipefail

find /usr /etc -xdev -newermt '1970-01-01T00:00:00Z' -exec touch -h -a -m -d '1970-01-01T00:00:00Z' {} +
