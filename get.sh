#!/bin/sh
# AGY-Band one-line installer (macOS / Linux).
#   curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.sh | sh -s -- --launcher
# Downloads the latest GitHub Release ZIP, verifies its SHA-256, runs install.sh, cleans up.
# Env: AGY_BAND_VERSION=v1.0.0 pins a release; AGY_BAND_BASE overrides the download base (URL or local dir).
set -eu

REPO="JetsonChan/agy-band"
BASE="${AGY_BAND_BASE:-https://github.com/$REPO/releases/download}"

die() { printf 'AGY-Band 安装失败：%s\n' "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

fetch() {
  case "$1" in
    /*) cp "$1" "$2" ;;
    *) have curl || die "需要 curl"; curl -fsSL --retry 2 -o "$2" "$1" ;;
  esac
}

tag="${AGY_BAND_VERSION:-}"
if [ -z "$tag" ]; then
  have curl || die "需要 curl"
  tag=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
    | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
fi
case "$tag" in
  ''|*[!0-9A-Za-z.v-]*) die "无法确定版本号：'$tag'" ;;
  v[0-9]*.[0-9]*.[0-9]*) ;;
  *) die "无法确定版本号：'$tag'" ;;
esac

zip="agy-band-$tag.zip"
tmp=$(mktemp -d 2>/dev/null || mktemp -d -t agy-band)
trap 'rm -rf "$tmp"' EXIT INT TERM

printf '下载 AGY-Band %s ...\n' "$tag"
fetch "$BASE/$tag/$zip" "$tmp/$zip"
fetch "$BASE/$tag/$zip.sha256" "$tmp/$zip.sha256"

expected=$(awk '{print $1}' "$tmp/$zip.sha256" | head -n 1)
if have sha256sum; then actual=$(sha256sum "$tmp/$zip" | awk '{print $1}')
elif have shasum; then actual=$(shasum -a 256 "$tmp/$zip" | awk '{print $1}')
else die "需要 sha256sum 或 shasum 来校验安装包"
fi
[ -n "$expected" ] && [ "$expected" = "$actual" ] || die "安装包 SHA-256 校验失败，已中止"

mkdir -p "$tmp/x"
if have unzip; then unzip -q "$tmp/$zip" -d "$tmp/x"
elif have bsdtar; then bsdtar -xf "$tmp/$zip" -C "$tmp/x"
elif have python3; then python3 -m zipfile -e "$tmp/$zip" "$tmp/x"
else die "需要 unzip 或 python3 来解压安装包"
fi
dir=$(find "$tmp/x" -mindepth 1 -maxdepth 1 -type d | head -n 1)
[ -n "$dir" ] && [ -f "$dir/install.sh" ] || die "安装包结构异常"

(cd "$dir" && sh ./install.sh "$@")
