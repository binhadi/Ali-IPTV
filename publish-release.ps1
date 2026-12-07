param(
  [Parameter(Mandatory = $true)]
  [string]$Repo,
  [string]$Tag = ""
)

$ErrorActionPreference = "Stop"
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $dir

$manifestPath = Join-Path $dir "version.json"
$manifest = Get-Content $manifestPath -Raw | ConvertFrom-Json
if (-not $Tag) {
  $Tag = "v$($manifest.version)"
}

$setupPath = Join-Path $dir $manifest.setupFile
$portablePath = Join-Path $dir $manifest.portableFile

if (!(Test-Path $setupPath) -or !(Test-Path $portablePath)) {
  Write-Error "Missing release .exe binaries in $dir"
  exit 1
}

# Refresh SHA-256 checksums before publishing
$manifest.setupSha256 = (Get-FileHash $setupPath -Algorithm SHA256).Hash.ToLower()
$manifest.portableSha256 = (Get-FileHash $portablePath -Algorithm SHA256).Hash.ToLower()
$manifest | ConvertTo-Json -Depth 4 | Set-Content -Path $manifestPath -Encoding UTF8

Write-Host "Updated version.json hashes for $Tag"

if (!(Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Warning "GitHub CLI (gh) not found. Push README.md & version.json with git, then upload .exe files manually on GitHub Releases ($Tag)."
  exit 0
}

git add README.md version.json .gitignore publish-release.ps1
git commit -m "Release $Tag" 2>$null
git push origin main

gh release create $Tag $setupPath $portablePath --repo $Repo --title "Ali IPTV $Tag" --notes "$($manifest.notesEn)`n`n$($manifest.notesAr)"
