#!/usr/bin/env bash
# restore.sh — 从 GitHub Releases 下载 ie-benchmarks 完整归档，校验 SHA256 并解压。
# Restore the full ie-benchmarks collection from GitHub Releases.
#
# 用法 / Usage:
#   ./restore.sh                 # 下载到 ./.release-assets/，解压出 ./ie-benchmarks/
#   DEST=/data ./restore.sh      # 解压到 /data/ie-benchmarks/
#   REPO=owner/name ./restore.sh # 仓库改名或移交后可覆盖
#   TAG=v1.0.0 ./restore.sh      # 指定 Release
#
# 依赖 / Requires: bash, tar, gzip, sha256sum, 以及 gh（已登录）或 curl。
set -euo pipefail

REPO="${REPO:-i3u8/ie-benchmarks}"
TAG="${TAG:-v1.0.0}"
DEST="${DEST:-.}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DL_DIR="${DL_DIR:-$PWD/.release-assets}"
ARCHIVE_BASE="ie-benchmarks.tar.gz"

mkdir -p "$DL_DIR" "$DEST"

echo "==> 下载 Release $TAG 的附件 ($REPO)"
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  gh release download "$TAG" --repo "$REPO" --dir "$DL_DIR" --clobber \
    --pattern "${ARCHIVE_BASE}*" --pattern "SHA256SUMS.txt"
else
  command -v curl >/dev/null 2>&1 || { echo "需要 gh 或 curl" >&2; exit 1; }
  BASE_URL="https://github.com/${REPO}/releases/download/${TAG}"
  # 以仓库内的 SHA256SUMS.txt 为准确定附件名；没有则用下载到的那份
  SUMS_SRC="$HERE/SHA256SUMS.txt"
  curl -fL --retry 3 -o "$DL_DIR/SHA256SUMS.txt" "$BASE_URL/SHA256SUMS.txt"
  [ -s "$SUMS_SRC" ] || SUMS_SRC="$DL_DIR/SHA256SUMS.txt"
  awk '{print $2}' "$SUMS_SRC" | sed 's/^\*//' | while read -r name; do
    [ "$name" = "SHA256SUMS.txt" ] && continue
    echo "    $name"
    curl -fL --retry 3 -o "$DL_DIR/$name" "$BASE_URL/$name"
  done
fi

echo "==> 校验 SHA256"
( cd "$DL_DIR" && sha256sum -c SHA256SUMS.txt )

echo "==> 合并分卷并解压到 $DEST/"
cd "$DL_DIR"
if [ -f "$ARCHIVE_BASE" ]; then
  tar -xzf "$ARCHIVE_BASE" -C "$DEST"
else
  shopt -s nullglob
  parts=( "${ARCHIVE_BASE}".part* )
  shopt -u nullglob
  if [ "${#parts[@]}" -eq 0 ]; then
    echo "未找到 $ARCHIVE_BASE 或 ${ARCHIVE_BASE}.part* 分卷" >&2
    exit 1
  fi
  # 按文件名排序拼接（.part000 .part001 ...）
  printf '%s\n' "${parts[@]}" | LC_ALL=C sort | xargs cat | tar -xzf - -C "$DEST"
fi

echo "==> 完成：$(cd "$DEST" && pwd)/ie-benchmarks"
