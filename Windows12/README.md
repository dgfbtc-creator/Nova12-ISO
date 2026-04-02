# Nova12 ISO

Nova12 ISO is a bootable Debian Live image project with a Windows-inspired desktop.

This repository is meant to help you build a custom ISO that:

- boots into a polished desktop session
- feels similar to a modern Windows layout
- can be extended with installers, settings apps, and shell tweaks

It does not contain Microsoft system files or claim to be an official Windows release.

## Project layout

- `build.ps1`: build the ISO from Windows by using Docker
- `builder/Dockerfile`: build container image
- `live-build/`: Debian live-build configuration
- `branding/`: wallpaper and brand assets

## Requirements

- Docker Desktop on Windows, or
- WSL / Debian / Ubuntu with `live-build`

Keep at least 20 GB of free disk space available for the build.

## Build from Windows

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\build.ps1
```

Expected output:

```text
dist\nova12-amd64.iso
```

## Build from Linux or WSL

```bash
cd live-build
sudo ./auto/config
sudo ./auto/build
```

## Build on GitHub Actions

If you do not want to install Debian, WSL, or Docker locally, you can build the ISO in GitHub Actions.

1. Create a new GitHub repository
2. Upload this project to that repository
3. Open the `Actions` tab
4. Run the `Build Nova12 ISO` workflow
5. Download the `nova12-amd64` artifact after the workflow finishes

The workflow file is:

`/.github/workflows/build-iso.yml`

It installs the Debian live-build toolchain on a Linux runner, builds the ISO, and uploads the result as a downloadable artifact.

For a step-by-step upload guide, see:

`GITHUB_UPLOAD.md`

## Current features

- Debian Bookworm live ISO base
- XFCE desktop with a Windows-like bottom panel
- LightDM auto login for live session demo
- Calamares installer included for disk installation
- custom wallpaper, welcome page, and first-run helper
- files placed in `/etc/skel` so new live users inherit the layout

## Good next steps

1. Add Calamares to make the ISO installable
2. Replace placeholder branding with your own name and logo
3. Build a richer start menu and settings app
4. Add custom icons, cursors, sounds, and lock screen styling
5. Tune shell behavior until it feels closer to your target look
