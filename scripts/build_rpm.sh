#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

mkdir -p build/rpmbuild/BUILD build/rpmbuild/RPMS \
    build/rpmbuild/SOURCES build/rpmbuild/SPECS build/rpmbuild/SRPMS dist
test -x build/debian/usr/local/bin/helloworld || {
    echo 'Build the DEB first to create the Linux binary.' >&2
    exit 1
}
source_dir=build/rpmbuild/SOURCES/helloworld-karim-assi-1.0
mkdir -p "$source_dir/docs"
cp build/debian/usr/local/bin/helloworld "$source_dir/helloworld"
cp README.md "$source_dir/README.md"
cp docs/help.txt docs/user_guide.txt "$source_dir/docs/"
tar -C build/rpmbuild/SOURCES -czf \
    build/rpmbuild/SOURCES/helloworld-karim-assi-1.0.tar.gz \
    helloworld-karim-assi-1.0
cp packaging/rpm/helloworld-karim-assi.spec build/rpmbuild/SPECS/
rpmbuild -ba --define "_topdir $PWD/build/rpmbuild" \
    build/rpmbuild/SPECS/helloworld-karim-assi.spec
cp build/rpmbuild/RPMS/x86_64/helloworld-karim-assi-1.0-1*.x86_64.rpm \
    dist/helloworld_Karim_Assi-1.0-1.x86_64.rpm
rpm -qip dist/helloworld_Karim_Assi-1.0-1.x86_64.rpm
rpm -qlp dist/helloworld_Karim_Assi-1.0-1.x86_64.rpm
