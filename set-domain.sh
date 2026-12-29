#!/usr/bin/env bash
# Usage: ./set-domain.sh example.com
# Moves the site to its own domain: writes it into index.html, 404.html, sitemap.xml, robots.txt and CNAME. Safe to run again.
set -euo pipefail
cd "$(dirname "$0")"
new=$(printf '%s' "${1:-}" | tr 'A-Z' 'a-z' | sed -E 's#^https?://##; s#/.*$##; s#^www\.##')
if ! printf '%s' "$new" | grep -Eq '^([a-z0-9]([a-z0-9-]*[a-z0-9])?\.)+[a-z]{2,}$'; then
  echo "Give a domain, for example: ./set-domain.sh example.com" >&2; exit 1
fi
if [ "$new" = "subul.me" ]; then echo "subul.me is the Subul team's site. Use another domain, or a subdomain." >&2; exit 1; fi
old=$(sed -nE 's#.*rel="canonical" href="(https://[^"]+/)".*#\1#p' index.html | head -1)
[ -n "$old" ] || { echo "Could not find the current address in index.html" >&2; exit 1; }
for f in index.html sitemap.xml robots.txt; do sed "s#${old//./\\.}#https://${new}/#g" "$f" > "$f.tmp" && mv "$f.tmp" "$f"; done
sed 's#/portfolio/#/#g' 404.html > 404.html.tmp && mv 404.html.tmp 404.html
printf '%s\n' "$new" > CNAME
echo "Domain set to $new. Next: commit, push, then add it in the repository's Settings > Pages."
