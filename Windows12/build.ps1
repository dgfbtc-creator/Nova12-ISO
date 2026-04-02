$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$ImageName = "nova12-builder:latest"
$OutputDir = Join-Path $ProjectRoot "dist"

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Error "Docker was not found. Install Docker Desktop, or use WSL to run live-build/auto/build directly."
}

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

Write-Host "Building builder image..."
docker build -t $ImageName (Join-Path $ProjectRoot "builder")

Write-Host "Running ISO build..."
docker run --rm `
    --privileged `
    -v "${ProjectRoot}:/workspace" `
    -w /workspace/live-build `
    $ImageName `
    bash -lc "chmod +x ./auto/config ./auto/build ./auto/clean ./config/hooks/live/0100-branding.chroot ./config/includes.chroot/usr/local/bin/nova12-firstboot && ./auto/clean && ./auto/config && ./auto/build && cp *.iso /workspace/dist/nova12-amd64.iso"

Write-Host ""
Write-Host "ISO output: $OutputDir\nova12-amd64.iso"
