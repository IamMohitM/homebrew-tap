#!/bin/bash
# Points Casks/flit.rb at the latest Flit release. Does nothing if it is already current.
set -euo pipefail
cd "$(dirname "$0")/.."
cask=Casks/flit.rb
read -r tag digest < <(gh api repos/IamMohitM/flit/releases/latest \
    --jq '[.tag_name, (.assets[] | select(.name == "Flit.dmg") | .digest)] | join(" ")')
version="${tag#v}"
if ! [[ "$version" =~ ^[0-9]+(\.[0-9]+)+$ ]]; then echo "Unexpected version: $tag" >&2; exit 1; fi
if grep -qF "version \"$version\"" "$cask"; then echo "Already on $version"; exit 0; fi

file="$(mktemp)"
trap 'rm -f "$file"' EXIT
curl -fsSL --retry 3 -o "$file" "https://github.com/IamMohitM/flit/releases/download/v$version/Flit.dmg"
sha="$(shasum -a 256 "$file" | cut -d' ' -f1)"
if [ "sha256:$sha" != "$digest" ]; then echo "The download does not match GitHub's checksum" >&2; exit 1; fi

sed -i.bak -E -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
rm "$cask.bak"
grep -qF "version \"$version\"" "$cask" && grep -qF "sha256 \"$sha\"" "$cask"
echo "Updated to $version"
