#!/usr/bin/env bash
# Install the repository's pinned Hugo extended release on Linux.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_dir="$(dirname -- "$script_dir")"
version="$(tr -d '[:space:]' < "$repo_dir/.hugo-version")"
install_dir="${1:?Usage: bash scripts/install-hugo.sh /absolute/install/directory}"

[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo 'Invalid Hugo version in .hugo-version' >&2
  exit 1
}
[[ "$install_dir" = /* ]] || {
  echo 'The installation directory must be absolute.' >&2
  exit 1
}
[[ "$(uname -s)" = Linux ]] || {
  echo 'This installer supports Linux; use the pinned extended release for your OS.' >&2
  exit 1
}
case "$(uname -m)" in
  x86_64) architecture=amd64 ;;
  aarch64 | arm64) architecture=arm64 ;;
  *) echo 'Unsupported architecture.' >&2; exit 1 ;;
esac

archive="hugo_extended_${version}_linux-${architecture}.tar.gz"
release_url="https://github.com/gohugoio/hugo/releases/download/v${version}"
download_dir="$(mktemp -d)"
trap 'rm -rf -- "$download_dir"' EXIT

curl --fail --silent --show-error --location --retry 3 \
  "$release_url/$archive" --output "$download_dir/$archive"
curl --fail --silent --show-error --location --retry 3 \
  "$release_url/hugo_${version}_checksums.txt" --output "$download_dir/checksums.txt"
(
  cd -- "$download_dir"
  awk -v filename="$archive" '$2 == filename { print; found = 1 } END { if (!found) exit 1 }' \
    checksums.txt > selected-checksum.txt
  sha256sum --check --strict selected-checksum.txt
)

mkdir -p -- "$install_dir"
tar -xzf "$download_dir/$archive" -C "$install_dir" hugo
"$install_dir/hugo" version
