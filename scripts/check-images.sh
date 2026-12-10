#!/usr/bin/env bash
# CI-173: the GitHub app cannot follow relative image paths in profile/README.md.
# Every image must be a full https address that answers 200 with an image type.
set -u
fail=0
for src in $(grep -oE 'src="[^"]+"' profile/README.md | sed 's/^src="//;s/"$//'); do
  case "$src" in
    https://*) ;;
    *) echo "✗ relative image path (the GitHub app shows a broken image): $src"; fail=1; continue ;;
  esac
  type=$(curl -sIL "$src" | grep -i '^content-type:' | tail -1 | tr -d '\r')
  code=$(curl -sL -o /dev/null -w '%{http_code}' "$src")
  if [ "$code" = 200 ] && echo "$type" | grep -qi 'image/'; then echo "✓ $src"; else echo "✗ $src → $code $type"; fail=1; fi
done
exit $fail
