#!/usr/bin/env bash
set -euo pipefail

cask="$(dirname "$0")/../Casks/lumus.rb"
next="$cask.next"
dmg="$(mktemp)"
trap 'rm -f "$dmg" "$next"' EXIT

fail() {
  echo "update-lumus: $1" >&2
  exit 1
}

read_field() {
  sed -n "s/^  $1 \"\(.*\)\"$/\1/p" "$cask"
}

current_version="$(read_field version)"
current_sha256="$(read_field sha256)"

tag="$(gh release view --repo httpepo/lumus --json tagName --jq .tagName)"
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
