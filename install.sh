#!/usr/bin/env bash
set -euo pipefail

REPO="nsimhaprasad/thinkcode-releases"
INSTALL_DIR="${HOME}/.local/bin"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

uname_s="$(uname -s)"
uname_m="$(uname -m)"

case "${uname_s}" in
  Darwin) os="darwin" ;;
  Linux) os="linux" ;;
  *)
    echo "Unsupported operating system: ${uname_s}" >&2
    exit 1
    ;;
esac

case "${uname_m}" in
  arm64|aarch64) arch="arm64" ;;
  x86_64|amd64) arch="x64" ;;
  *)
    echo "Unsupported architecture: ${uname_m}" >&2
    exit 1
    ;;
esac

asset="thinkcode-${os}-${arch}.tar.gz"
api_url="https://api.github.com/repos/${REPO}/releases/latest"
asset_url="$(curl -fsSL "${api_url}" | python3 -c 'import json,sys; data=json.load(sys.stdin); target=sys.argv[1]; print(next((a["browser_download_url"] for a in data.get("assets", []) if a.get("name")==target), ""))' "${asset}")"

if [[ -z "${asset_url}" ]]; then
  echo "Could not find release asset ${asset}" >&2
  exit 1
fi

mkdir -p "${INSTALL_DIR}"
curl -fsSL "${asset_url}" -o "${TMP_DIR}/${asset}"
tar -xzf "${TMP_DIR}/${asset}" -C "${TMP_DIR}"
cp "${TMP_DIR}/${asset%.tar.gz}/bin/thinkcode" "${INSTALL_DIR}/thinkcode"
chmod +x "${INSTALL_DIR}/thinkcode"

echo "Installed thinkcode to ${INSTALL_DIR}/thinkcode"
case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) ;;
  *) echo "Add ${INSTALL_DIR} to PATH if needed." ;;
esac
