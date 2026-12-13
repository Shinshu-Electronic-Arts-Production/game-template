#!/usr/bin/env bash
# リポジトリ名が作品一覧サイト（…github.io/）のパスとぶつからないか確認する。
#   使い方: check-repo-name.sh <リポジトリ名>
# 作品の Pages は …github.io/<リポジトリ名>/ に出るので、サイトのトップにあるパスと同じ名前だと
# 作品か作品一覧サイトのどちらかが表示されなくなる。
# サイトのトップにページやフォルダを増やしたら、ここにも足す（作品一覧サイトの docs/DESIGN.md 参照）。
set -euo pipefail

RESERVED=(games tags authors about _astro favicon.svg 404.html)

name=$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')
for r in "${RESERVED[@]}"; do
  if [ "$name" = "$r" ]; then
    echo "::error::リポジトリ名「$1」は作品一覧サイトのページと URL がぶつかるので、ブラウザ版を公開できません。Settings → General からリポジトリ名を変えてください（使えない名前: ${RESERVED[*]}）。"
    exit 1
  fi
done
echo "リポジトリ名「$1」は使えます。"
