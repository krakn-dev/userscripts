#!/usr/bin/env bash
# Checks every userscript: JavaScript syntax, a complete metadata block,
# and update links that point at this repository.
set -u
fail=0
for f in $(git ls-files '*.js'); do
  node --check "$f" || { echo "FAIL syntax: $f"; fail=1; }
  meta="$(sed -n '/==UserScript==/,/==\/UserScript==/p' "$f")"
  for key in name version; do
    grep -qE "^// @$key " <<<"$meta" || { echo "FAIL no @$key: $f"; fail=1; }
  done
  grep -qE '^// @(match|include) ' <<<"$meta" || { echo "FAIL no @match or @include: $f"; fail=1; }
  grep -qE '^// @grant ' <<<"$meta" || { echo "FAIL no @grant: $f"; fail=1; }
  while read -r url; do
    case "$url" in
      "https://raw.githubusercontent.com/krakn-dev/userscripts/main/$f") ;;
      *) echo "FAIL update link does not point at $f in this repo: $url"; fail=1 ;;
    esac
  done < <(grep -oE '^// @(updateURL|downloadURL) +[^ ]+' <<<"$meta" | awk '{print $3}')
done
[ $fail = 0 ] && echo "ALL CHECKS PASSED" || { echo "SOME CHECKS FAILED"; exit 1; }
