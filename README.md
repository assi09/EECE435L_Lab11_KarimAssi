# EECE435L Lab 11: Configuration and Deployment Tools

Karim Assi (`kha29@mail.aub.edu`)

This project builds a Windows MSI and a Debian DEB for console programs that print `Hello, World from Karim_Assi!`. The optional RPM uses the same Linux C source. The two programs are separate because `.exe` and Linux ELF files target different operating systems.

## Contents

- `src/helloworld_windows.cpp`: Windows C++ application.
- `src/helloworld.c`: Linux C application.
- `packaging/windows/helloworld.wxs`: WiX installer definition with one feature, two components, and the Program Files application and documentation directories.
- `packaging/debian/control`: DEB metadata, including name, version, architecture, and maintainer.
- `docs/help.txt` and `docs/user_guide.txt`: documentation installed with the programs.
- `scripts/`: repeatable build commands.
- `dist/`: built MSI, DEB, optional RPM, and source ZIP.
- `evidence/`: package creation and installation checks.

## Build and run

On Debian or Ubuntu x86-64, install `gcc` and `dpkg-dev`, then run `sh scripts/build_deb.sh`. The result is `dist/helloworld_Karim_Assi_1.0_amd64.deb`. Install and test it with:

```sh
sudo dpkg -i dist/helloworld_Karim_Assi_1.0_amd64.deb
dpkg -l helloworld-karim-assi
helloworld
```

On this Mac, the same build and installation verification run inside an isolated Debian x86-64 container:

```sh
docker build --platform linux/amd64 -f packaging/Dockerfile.build -t lab11-builder .
docker run --rm --platform linux/amd64 -v "$PWD:/work" -w /work lab11-builder \
  sh scripts/prove_deb_install.sh
```

The second command displays `dpkg-deb --build`, package metadata and contents, `dpkg -i`, `dpkg -l`, and the greeting. Follow `LINUX_PROOF_STEPS.md` to capture the required real Terminal screenshots.

The Linux source can also be built directly with `gcc -o helloworld src/helloworld.c` and run with `./helloworld`.

For the optional RPM, first build the DEB to create the x86-64 Linux binary. On Fedora x86-64, install `rpm-build`, then run `sh scripts/build_rpm.sh`. The RPM uses that same binary. Run `sh scripts/build_source_zip.sh` to recreate `dist/source.zip`.

For Windows, the `helloworld.wxs` source uses WiX v3 syntax. On a Windows machine with WiX v3 installed and its tools on `PATH`, run `packaging\windows\build_with_wix.cmd` from Command Prompt. The repository includes the compiled `dist/helloworld_Karim_Assi.exe` needed by that command. The committed `dist/helloworld_Karim_Assi.msi` was built on Windows with WiX 3.14.1. On Linux, `sh scripts/build_msi.sh` offers an alternative build using the MinGW cross-compiler and `wixl`, a WiX-compatible MSI compiler. Install the MSI on Windows, then run `"C:\Program Files\Hello World Karim Assi\helloworld.exe"` in Command Prompt. The MSI includes the executable, this README, help, and user guide.

## Package structure and metadata

The MSI's `MainFeature` selects the application and documentation components. `INSTALLFOLDER` places the executable under Program Files; `DOCSFOLDER` places the README, help, and guide in `docs`. Windows Installer uses the component records to install, maintain, and remove the files. `msiinfo` can inspect the MSI Property and File tables.

The DEB contains a `DEBIAN/control` metadata file and a filesystem payload. Its payload installs `helloworld` under `/usr/local/bin` and documentation under `/usr/share/doc/helloworld-karim-assi`, matching the handout layout. `dpkg-deb --info` displays the control metadata; `dpkg-deb --contents` lists installed paths. The control file identifies package name, version, section, priority, architecture, maintainer, and description. The optional RPM's SPEC file provides the equivalent metadata and build/install/file-list instructions.

## Submission evidence

The repository includes the MSI, DEB, optional RPM, `source.zip`, metadata files, and build and installation logs. Windows screenshots in `evidence/windows/` show the WiX build, MSI file, installed entry, executable output, and installed metadata. The installer window was not captured, but the installed entry and successful run show the installation result. The Debian command log is in `evidence/debian_build_and_install.log`; four real Debian screenshots in `evidence/debian/` show package creation, installation, installed status, and execution. See `WINDOWS_PROOF_STEPS.md` and `LINUX_PROOF_STEPS.md`.
