#!/usr/bin/env bash
# Export tracked CVA6 and recursive submodule trees, without Git metadata.
set -euo pipefail
source_repo=$(realpath "$1")
output=$(realpath "$2")
stage=$(mktemp -d)
mkdir "$stage/cva6-pulp-v1.0.0"
tree="$stage/cva6-pulp-v1.0.0"
git -C "$source_repo" archive HEAD | tar -x -C "$tree"
git -C "$source_repo" rev-parse HEAD > "$tree/SOURCE_REVISION"
git -C "$source_repo" submodule status --recursive > "$tree/SUBMODULE_REVISIONS"
while read -r revision submodule rest; do
  [[ "$revision" =~ ^[0-9a-f]{40}$ ]]
  mkdir -p "$tree/$submodule"
  git -C "$source_repo/$submodule" archive "$revision" | tar -x -C "$tree/$submodule"
done < "$tree/SUBMODULE_REVISIONS"
# Runtime overlay remains in its own pinned path in the main ZIP.
tar -czf "$output/cva6-pulp-v1.0.0-source.tar.gz" -C "$stage" cva6-pulp-v1.0.0
printf 'Source snapshot staged at %s\n' "$tree"
