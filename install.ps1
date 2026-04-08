$ErrorActionPreference = "Stop"

$Repo = "nsimhaprasad/thinkcode-releases"
$InstallDir = Join-Path $HOME ".thinkcode\bin"
$TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("thinkcode-" + [guid]::NewGuid().ToString())
New-Item -ItemType Directory -Path $TempDir | Out-Null

try {
  $arch = if ([Environment]::Is64BitOperatingSystem) { "x64" } else { throw "Unsupported architecture" }
  if ($env:PROCESSOR_ARCHITECTURE -eq "ARM64") { $arch = "arm64" }

  $asset = "thinkcode-windows-$arch.tar.gz"
  $apiUrl = "https://api.github.com/repos/$Repo/releases/latest"
  $release = Invoke-RestMethod -Uri $apiUrl
  $assetUrl = ($release.assets | Where-Object { $_.name -eq $asset } | Select-Object -First 1).browser_download_url

  if (-not $assetUrl) {
    throw "Could not find release asset $asset"
  }

  New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
  $archivePath = Join-Path $TempDir $asset
  Invoke-WebRequest -Uri $assetUrl -OutFile $archivePath
  tar -xzf $archivePath -C $TempDir

  $binaryPath = Join-Path $TempDir ("thinkcode-windows-" + $arch + "\bin\thinkcode.exe")
  Copy-Item $binaryPath (Join-Path $InstallDir "thinkcode.exe") -Force

  Write-Host "Installed thinkcode to $(Join-Path $InstallDir 'thinkcode.exe')"
  if (-not (($env:PATH -split ';') -contains $InstallDir)) {
    Write-Host "Add $InstallDir to PATH if needed."
  }
}
finally {
  Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
}
