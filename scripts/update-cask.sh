#!/usr/bin/env bash
# Updates Casks/<cask>.rb to the latest GitHub release of the repository in the cask's url.
# Usage: scripts/update-cask.sh <cask>
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: scripts/update-cask.sh <cask>" >&2
  exit 2
fi
name="$1"
cask="$(dirname "$0")/../Casks/$name.rb"
next="$cask.next"
dmg="$(mktemp)"
trap 'rm -f "$dmg" "$next"' EXIT

fail() {
  echo "update-cask: $name: $1" >&2
  exit 1
}

read_field() {
  sed -n "s/^  $1 \"\(.*\)\"$/\1/p" "$cask"
}

if [[ ! -f "$cask" ]]; then
  fail "there is no $cask"
fi

current_version="$(read_field version)"
current_sha256="$(read_field sha256)"
repo="$(read_field url | sed -n 's|^https://github\.com/\([^/]*/[^/]*\)/releases/download/.*$|\1|p')"
if [[ -z "$repo" ]]; then
  fail "the url of $cask is not a GitHub release download"
fi

tag="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
version="${tag#v}"
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  fail "the latest tag $tag is not v<major>.<minor>.<patch>"
fi

lowest="$(printf '%s\n' "$version" "$current_version" | sort -V | head -n 1)"
if [[ "$version" != "$current_version" && "$lowest" == "$version" ]]; then
  fail "the latest release $version is older than the cask's $current_version"
fi

url="$(sed -n -e "s/#{version}/$version/g" -e 's/^  url "\(.*\)"$/\1/p' "$cask")"
curl --fail --location --silent --show-error --output "$dmg" "$url"
sha256="$(shasum -a 256 "$dmg" | cut -d ' ' -f 1)"

if [[ "$version" == "$current_version" ]]; then
  if [[ "$sha256" != "$current_sha256" ]]; then
    fail "the DMG of $version changed since the cask pinned it"
  fi
  echo "$version"
  exit 0
fi

sed \
  -e "s/^  version \".*\"$/  version \"$version\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"$sha256\"/" \
  "$cask" > "$next"
if ! grep -qxF "  version \"$version\"" "$next" || ! grep -qxF "  sha256 \"$sha256\"" "$next"; then
  fail "$cask has no version or sha256 line to rewrite"
fi
mv "$next" "$cask"
echo "$version"
