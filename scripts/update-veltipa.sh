#!/usr/bin/env bash
# Update the Veltipa cask to the latest published release.
# Usage: scripts/update-veltipa.sh [cask-file]   (needs gh, curl, shasum)
set -euo pipefail

repo="aloulouamine/veltipa"
cask="${1:-$(dirname "$0")/../Casks/veltipa.rb}"
number='(0|[1-9][0-9]*)'
semver="^${number}\.${number}\.${number}$"

die() {
  echo "error: $*" >&2
  exit 1
}

current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
[[ "$current" =~ $semver ]] || die "unexpected version in $cask: '$current'"

# This endpoint never returns drafts or prereleases.
tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
latest="${tag#v}"
[[ "$tag" == v* && "$latest" =~ $semver ]] || die "release tag is not vX.Y.Z: '$tag'"

if [[ "$latest" == "$current" ]]; then
  echo "Veltipa $current is already up to date."
  exit 0
fi
newest=$(printf '%s\n' "$current" "$latest" | sort -V | tail -n 1)
[[ "$newest" == "$latest" ]] || die "refusing to downgrade from $current to $latest"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
url="https://github.com/$repo/releases/download/v$latest/Veltipa-$latest.dmg"
curl -fsSL --retry 3 -o "$tmp/app.dmg" "$url"
curl -fsSL --retry 3 -o "$tmp/app.dmg.sha256" "$url.sha256"

actual=$(shasum -a 256 "$tmp/app.dmg" | cut -d ' ' -f 1)
published=$(cut -d ' ' -f 1 "$tmp/app.dmg.sha256")
[[ "$actual" =~ ^[0-9a-f]{64}$ ]] || die "could not compute the SHA-256"
[[ "$actual" == "$published" ]] || die "SHA-256 mismatch: computed $actual, published $published"

sed -e "s/^  version \".*\"$/  version \"$latest\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"$actual\"/" "$cask" > "$tmp/cask.rb"
grep -qxF "  version \"$latest\"" "$tmp/cask.rb" || die "version line not updated"
grep -qxF "  sha256 \"$actual\"" "$tmp/cask.rb" || die "sha256 line not updated"
cat "$tmp/cask.rb" > "$cask"
echo "Veltipa updated from $current to $latest."
