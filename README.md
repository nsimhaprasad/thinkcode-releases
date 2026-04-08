# Thinkcode Releases

This repository hosts public Thinkcode release artifacts only.

The private source code lives in `nsimhaprasad/thinkcode`.

## Install

macOS and Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/nsimhaprasad/thinkcode-releases/main/install.sh | bash
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/nsimhaprasad/thinkcode-releases/main/install.ps1 | iex
```

## What Gets Installed

The installers fetch the latest GitHub release from this repository and install the `thinkcode` binary into a user-local directory.

- macOS/Linux: `~/.local/bin/thinkcode`
- Windows: `%USERPROFILE%\.thinkcode\bin\thinkcode.exe`

## Release Assets

Current asset naming:

- `thinkcode-darwin-arm64.tar.gz`
- `thinkcode-darwin-x64.tar.gz`
- `thinkcode-linux-arm64.tar.gz`
- `thinkcode-linux-x64.tar.gz`
- `thinkcode-windows-arm64.tar.gz`
- `thinkcode-windows-x64.tar.gz`

Additional baseline and musl archives may also be attached for compatibility testing.
