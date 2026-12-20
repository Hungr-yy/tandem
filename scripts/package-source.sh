#!/usr/bin/env bash
# Publish the corresponding source alongside the generated site.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_dir="$(dirname -- "$script_dir")"
output_path="${1:-$repo_dir/public/source/tandem-source.tar.gz}"
hugo_bin="${HUGO_BIN:-hugo}"

[[ "$output_path" = /* ]] || {
  echo 'The source archive output path must be absolute.' >&2
  exit 1
}
hugo_bin="$(realpath -- "$(command -v "$hugo_bin")")"
expected_version="$(tr -d '[:space:]' < "$repo_dir/.hugo-version")"
actual_version="$("$hugo_bin" version)"
actual_version="${actual_version#hugo v}"
actual_version="${actual_version%% *}"
actual_version="${actual_version%%-*}"
actual_version="${actual_version%%+*}"
[[ "$actual_version" = "$expected_version" ]] || {
  echo "Use Hugo $expected_version to package this site's source." >&2
  exit 1
}

# Include working-tree files, even before the first review commit. This explicit
# list excludes generated public/, caches, Git metadata, and local review files.
source_paths=(
  .hugo-version
  .gitignore
  .github/workflows/deploy.yml
  go.mod
  go.sum
  hugo.toml
  README.md
  LICENSE
  THIRD_PARTY_NOTICES.md
  assets
  data
  layouts
  static
  scripts
)
for path in "${source_paths[@]}"; do
  [[ -e "$repo_dir/$path" ]] || {
    echo "Missing source archive input: $path" >&2
    exit 1
  }
done

stage_dir="$(mktemp -d)"
archive_tmp=''
trap 'rm -rf -- "$stage_dir"; if [[ -n "$archive_tmp" ]]; then rm -f -- "$archive_tmp"; fi' EXIT
source_dir="$stage_dir/tandem-source"
mkdir -- "$source_dir"
(
  cd -- "$repo_dir"
  cp -a --parents -- "${source_paths[@]}" "$source_dir/"
)

# Hugo vendors the exact locked module's templates, assets and configuration.
# Work in a temporary copy so packaging never modifies the repository or adds
# a root _vendor directory. The archive can then rebuild without the network.
"$hugo_bin" mod vendor --source "$source_dir"
[[ -f "$source_dir/_vendor/modules.txt" ]] || {
  echo 'Hugo did not produce a vendored module manifest.' >&2
  exit 1
}

output_dir="$(dirname -- "$output_path")"
mkdir -p -- "$output_dir"
archive_tmp="$(mktemp "$output_dir/.tandem-source.XXXXXX.tar.gz")"
tar -czf "$archive_tmp" -C "$stage_dir" tandem-source
mv -- "$archive_tmp" "$output_path"
archive_tmp=''
echo "Corresponding source: $output_path"
