#!/usr/bin/env bash
# Gera o site e publica em polyglotdata.com (branch gh-pages). Não altera a master.
set -euo pipefail
cd "$(dirname "$0")"

npx quartz build
[ "$(cat public/CNAME)" = "polyglotdata.com" ]
touch public/.nojekyll

git fetch -q origin gh-pages
anterior=$(git rev-parse FETCH_HEAD)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
GIT_INDEX_FILE="$tmp/index" git --work-tree=public add -A -f .
arvore=$(GIT_INDEX_FILE="$tmp/index" git write-tree)

if [ "$arvore" = "$(git rev-parse "$anterior^{tree}")" ]; then
  echo "Nada novo para publicar."
  exit 0
fi
novo=$(git commit-tree "$arvore" -p "$anterior" -m "Publica o site em $(date +%Y-%m-%d)")
if [ "${1:-}" = "--teste" ]; then
  git diff --stat "$anterior" "$novo"
  echo "Teste: nada foi enviado."
  exit 0
fi
git push origin "$novo:refs/heads/gh-pages"
echo "Publicado. O site atualiza em alguns minutos."
