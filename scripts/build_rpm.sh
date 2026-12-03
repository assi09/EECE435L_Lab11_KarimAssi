#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

mkdir -p build/rpmbuild/BUILD build/rpmbuild/RPMS \
    build/rpmbuild/SOURCES build/rpmbuild/SPECS build/rpmbuild/SRPMS dist
tar -czf build/rpmbuild/SOURCES/helloworld-karim-assi-1.0.tar.gz \
    --transform='s,^,helloworld-karim-assi-1.0/,' \
    src docs README.md
cp packaging/rpm/helloworld-karim-assi.spec build/rpmbuild/SPECS/
rpmbuild -ba --define "_topdir $PWD/build/rpmbuild" \
    build/rpmbuild/SPECS/helloworld-karim-assi.spec
cp build/rpmbuild/RPMS/x86_64/helloworld-karim-assi-1.0-1*.x86_64.rpm \
    dist/helloworld_Karim_Assi-1.0-1.x86_64.rpm
rpm -qip dist/helloworld_Karim_Assi-1.0-1.x86_64.rpm
rpm -qlp dist/helloworld_Karim_Assi-1.0-1.x86_64.rpm
