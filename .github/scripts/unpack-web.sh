#!/usr/bin/env bash
# web.zip を展開し、GitHub Pages に載せられる形か確認する。
#   使い方: unpack-web.sh <web.zip> <展開先>
set -euo pipefail

zip="$1"
out="$2"
limit=$((1000 * 1000 * 1000)) # GitHub Pages の公開サイトは 1 GB まで

fail() {
  echo "::error::$1"
  exit 1
}

[ -f "$zip" ] || fail "web.zip が見つかりません: $zip"

# zip の外に書き出すパス（絶対パス・..）が入っていたら展開しない
if unzip -Z1 "$zip" | grep -qE '(^/|(^|/)\.\.(/|$))'; then
  fail "web.zip に不正なパス（/ で始まる、または .. を含む）があります。"
fi

rm -rf "$out"
mkdir -p "$out"
unzip -q "$zip" -d "$out"

# よくある間違い：フォルダごと zip にして index.html が 1 階層下にある
if [ ! -f "$out/index.html" ]; then
  mapfile -t entries < <(find "$out" -mindepth 1 -maxdepth 1)
  if [ "${#entries[@]}" -eq 1 ] && [ -d "${entries[0]}" ] && [ -f "${entries[0]}/index.html" ]; then
    echo "::notice::index.html が「$(basename "${entries[0]}")」フォルダの中にあったので、その中身を公開します。"
    inner="${entries[0]}"
    tmp="$out.inner"
    mv "$inner" "$tmp"
    rm -rf "$out"
    mv "$tmp" "$out"
  else
    fail "web.zip の直下に index.html がありません。ビルドしたフォルダの「中身」を選んで zip にしてください。"
  fi
fi

size=$(du -sb "$out" | cut -f1)
if [ "$size" -gt "$limit" ]; then
  fail "展開後のサイズが $((size / 1000 / 1000)) MB あり、GitHub Pages の上限（1 GB）を超えています。"
fi

# Unity の Brotli 圧縮は GitHub Pages では読み込めない（Content-Encoding を設定できないため）
if find "$out" -name '*.br' -print -quit | grep -q .; then
  echo "::warning::.br（Brotli 圧縮）のファイルがあります。GitHub Pages では Gzip + Decompression Fallback か、圧縮なしにしてください（README 参照）。"
fi

echo "展開しました: $((size / 1000 / 1000)) MB"
