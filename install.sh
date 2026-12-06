#!/bin/sh
# Install the supergit command line, then its KiCad plugin into every KiCad 9 or newer here.
#   curl -fsSL https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/install.sh | sh
# SUPERGIT_INSTALL_DIR picks the folder (default ~/.local/bin, where the KiCad plugin looks);
# SUPERGIT_DOWNLOAD_URL a mirror of the release downloads.
set -eu

repo=AbnormalPilot/supergit-releases
case "$(uname -s)-$(uname -m)" in
  Darwin-arm64) target=aarch64-apple-darwin ;;
  Darwin-x86_64) target=x86_64-apple-darwin ;;
  Linux-x86_64) target=x86_64-unknown-linux-gnu ;;
  Linux-aarch64 | Linux-arm64) target=aarch64-unknown-linux-gnu ;;
  *) echo "supergit has no build for $(uname -s) $(uname -m) yet; see https://github.com/$repo" >&2; exit 1 ;;
esac
dir=${SUPERGIT_INSTALL_DIR:-$HOME/.local/bin}
name=supergit-$target.tar.gz
url=${SUPERGIT_DOWNLOAD_URL:-https://github.com/$repo/releases/latest/download}/$name

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
echo "Downloading $url"
curl -fsSL "$url" -o "$tmp/$name"
curl -fsSL "$url.sha256" -o "$tmp/$name.sha256"
if command -v sha256sum >/dev/null 2>&1; then sum=$(sha256sum "$tmp/$name"); else sum=$(shasum -a 256 "$tmp/$name"); fi
if [ "${sum%% *}" != "$(cut -d' ' -f1 "$tmp/$name.sha256")" ]; then
  echo "The download is damaged (its checksum does not match). Nothing was installed; try again." >&2
  exit 1
fi
tar -xzf "$tmp/$name" -C "$tmp"
mkdir -p "$dir"
mv "$tmp/supergit" "$dir/supergit"
chmod +x "$dir/supergit"
echo "Installed $("$dir/supergit" --version) to $dir/supergit"

"$dir/supergit" kicad-plugin ||
  echo "No KiCad 9 or newer found. After installing KiCad, run: $dir/supergit kicad-plugin"
case ":$PATH:" in
  *":$dir:"*) ;;
  *) echo "Add $dir to your PATH to run supergit from a terminal." ;;
esac
if [ "$dir" != "$HOME/.local/bin" ]; then
  echo "KiCad looks in ~/.local/bin: start KiCad with SUPERGIT_BIN=$dir/supergit, or install there."
fi
