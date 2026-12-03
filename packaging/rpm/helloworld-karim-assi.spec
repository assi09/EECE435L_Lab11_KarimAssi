Name:           helloworld-karim-assi
Version:        1.0
Release:        1%{?dist}
Summary:        Hello World application by Karim Assi
License:        Unspecified
Source0:        %{name}-%{version}.tar.gz
BuildRequires:  gcc

%description
A small console program that prints a personalized greeting.

%prep
%setup -q

%build
gcc -O2 -Wall -Wextra -o helloworld src/helloworld.c

%install
mkdir -p %{buildroot}/usr/local/bin
mkdir -p %{buildroot}/usr/share/doc/helloworld-karim-assi
install -m 755 helloworld %{buildroot}/usr/local/bin/helloworld
install -m 644 README.md docs/help.txt docs/user_guide.txt \
    %{buildroot}/usr/share/doc/helloworld-karim-assi/

%files
/usr/local/bin/helloworld
/usr/share/doc/helloworld-karim-assi/README.md
/usr/share/doc/helloworld-karim-assi/help.txt
/usr/share/doc/helloworld-karim-assi/user_guide.txt

%changelog
* Thu Dec 03 2026 Karim Assi <kha29@mail.aub.edu> - 1.0-1
- Initial package
