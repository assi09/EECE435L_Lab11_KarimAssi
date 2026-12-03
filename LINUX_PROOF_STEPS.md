# Debian creation and installation screenshots

The handout asks for real Terminal screenshots of package creation, installation, the installed package listing, and the running program. These commands run in an x86-64 Debian container on the Mac, so `dpkg` performs a real Linux installation without changing macOS.

From Terminal in the Lab 11 project folder, run:

```sh
docker build --platform linux/amd64 -f packaging/Dockerfile.build -t lab11-builder .
docker run --rm -it --platform linux/amd64 -v "$PWD:/work" -w /work lab11-builder bash
```

Inside the Debian prompt, run each command separately and capture the output before entering the next one:

```sh
sh scripts/build_deb.sh
dpkg -i dist/helloworld_Karim_Assi_1.0_amd64.deb
dpkg -l helloworld-karim-assi
helloworld
```

Save the four unaltered screenshots as `evidence/debian/01_deb_creation.png`, `02_deb_installation.png`, `03_installed_package.png`, and `04_linux_execution.png`. Then type `exit` to close the container.
