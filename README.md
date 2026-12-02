# CuteFish Desktop for Arch Linux

Community-maintained Arch Linux PKGBUILDs for building the CuteFish Desktop Environment and its applications from source.

The goal of this repository is to provide a collection of Arch Linux packages that makes it possible to build and install CuteFish on an existing Arch Linux system, without relying on Debian packages or conversion tools such as `debtap`.

> **Disclaimer:** This is an independent community project. It is not affiliated with, endorsed by, or officially maintained by the CuteFish developers or the Arch Linux project.

## Contents

All package recipes are located in `PKGBUILDs/`.

| Package | Description |
|---|---|
| `cutefish-clock` | Clock application, alarms, timers and stopwatch |
| `cutefish-compositor` | CuteFish Wayland compositor |
| `cutefish-core` | Core desktop components and session services |
| `cutefish-disk-utility` | Disk and filesystem management utility |
| `cutefish-filemanager` | File manager |
| `cutefish-framework` | Shared desktop framework |
| `cutefish-ghostty-vt` | Static Ghostty VT library used by the terminal |
| `cutefish-icon-theme` | CuteFish icon theme |
| `cutefish-preview` | File preview application |
| `cutefish-qt-plugins` | CuteFish Qt platform and image plugins |
| `cutefish-settings` | System settings application |
| `cutefish-system-monitor` | System and resource monitor |
| `cutefish-terminal` | Terminal emulator |
| `cutefish-toolkit` | Shared CuteFish UI toolkit |
| `lzfse` | LZFSE compression library |
| `xdg-desktop-portal-cutefish` | CuteFish XDG Desktop Portal backend |

Each package directory contains:

- `PKGBUILD` — Arch Linux package build instructions.
- `.SRCINFO` — Package metadata used by repository hosting services and package tooling.

The `cutefish-ghostty-vt` directory also contains Minisign signature files used to verify upstream release archives.

## Requirements

- Arch Linux (x86_64)
- `base-devel`
- Git
- An internet connection
- Sufficient disk space for source downloads and compilation

Additional build and runtime dependencies are declared in each `PKGBUILD` and are handled by `makepkg` and Pacman.

## Building packages

Clone this repository:

```bash
git clone https://github.com/The-GOAT-ArchLinux/Cutefish-DE-Archlinux-Install.git
cd Cutefish-DE-Archlinux-Install
```

Build an individual package by entering its directory and running:

```bash
cd PKGBUILDs/cutefish-icon-theme
makepkg -si
```

`makepkg -si` resolves declared dependencies, builds the package and asks Pacman to install it.

### Build order

Some packages depend on other packages in this repository. For a complete installation, build them in dependency order:

1. `cutefish-icon-theme`
2. `lzfse`
3. `cutefish-toolkit`
4. `cutefish-framework`
5. `cutefish-ghostty-vt`
6. `cutefish-qt-plugins`
7. `cutefish-core`
8. `cutefish-compositor`
9. `cutefish-disk-utility`
10. `cutefish-filemanager`
11. `cutefish-preview`
12. `cutefish-system-monitor`
13. `cutefish-clock`
14. `cutefish-terminal`
15. `xdg-desktop-portal-cutefish`
16. `cutefish-settings`

Build packages as a regular user, not as root. `makepkg` will request administrative privileges when installation requires them.

## Source integrity and versioning

The PKGBUILDs use pinned upstream Git revisions rather than tracking moving branches. This helps keep builds consistent and makes it easier to identify the source code used for a package.

Release archives with published checksums and signatures are verified where supported by the upstream project. The Ghostty VT package additionally verifies its upstream Minisign signatures.

Some upstream projects download additional, version-pinned build dependencies during preparation. These downloads are performed by the upstream build scripts.

## Project status

This repository is an independent packaging effort. The packages are built from upstream source code with Arch Linux-specific build instructions and compatibility adjustments where necessary.

Not every upstream component or application is necessarily included. Check the package list above for the current scope.

## Contributing

Issues, suggestions and improvements are welcome.

When submitting changes:

- Keep package versions and source revisions explicit.
- Regenerate `.SRCINFO` after changing a `PKGBUILD`:

  ```bash
  makepkg --printsrcinfo > .SRCINFO
  ```

- Test package builds before submitting changes.
- Avoid committing generated packages, build directories, downloaded source archives or temporary files.

## License

Each package follows the license of its respective upstream project. Refer to the upstream source repositories and the license files installed by each package for details.
