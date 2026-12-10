#!/usr/bin/env bash
# Build the i386 code generator as an amd64 program using the matching Ubuntu sources.
# Run inside the persistent Xenial build container.
set -euo pipefail
output=$1
version=3.0.0+dfsg-2
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
cd "$scratch"
mkdir -p lists/partial debs units apt-parts
printf 'Dir::Etc::Parts "%s";\n' "$scratch/apt-parts" >apt.conf
export APT_CONFIG="$scratch/apt.conf"
printf '%s\n' 'deb [arch=amd64] http://archive.ubuntu.com/ubuntu xenial universe' >sources.list
apt=(apt-get -o "Dir::State::lists=$scratch/lists" -o "Dir::Etc::sourcelist=$scratch/sources.list"
     -o Dir::Etc::sourceparts=- -o APT::Get::List-Cleanup=0 -o Acquire::Languages=none)
"${apt[@]}" -qq update
(cd debs && "${apt[@]}" download "fpc-source-3.0.0=$version" "fp-compiler-3.0.0:amd64=$version" "fp-units-rtl-3.0.0:amd64=$version" 'lazarus-src-1.6=1.6+dfsg-1')
# Xenial's current GCC 5 patch level ships different crtbegin/crtend objects.
# The release ELF identifies the earlier GCC package in its .comment section.
crt_deb=libgcc-5-dev_5.4.0-6ubuntu1~16.04.4_i386.deb
/usr/lib/apt/apt-helper download-file "http://launchpadlibrarian.net/291929427/$crt_deb" "debs/$crt_deb" \
    SHA256:9f3d5ce7fa3a4c644e5a7e5742e25efcac9eb7df4cbaeec3878883b793c599bb
for package in debs/*.deb; do dpkg-deb -x "$package" "$scratch"; done
host="$scratch/usr/lib/fpc/3.0.0"
cd "$scratch/usr/share/fpcsrc/3.0.0/compiler"
"$host/ppcx64" -n "-Fu$host/units/x86_64-linux/*" -Fui386 -Fux86 -Fusystems -Fii386 \
    -di386 -dGDB -dBROWSERLOG -O2 -Xs "-FU$scratch/units" "-o$scratch/ppcross386" pp.pas
install -m 755 "$scratch/ppcross386" "$output.new"
install -m 755 "$scratch/usr/bin/fpcres-3.0.0" "${output%/*}/fpcres.new"
mv "${output%/*}/fpcres.new" "${output%/*}/fpcres"
mkdir -p "${output%/*}/crt" "${output%/*}/mouseandkeyinput"
install -m 644 "$scratch/usr/lib/gcc/i686-linux-gnu/5"/crt{begin,end}.o "${output%/*}/crt/"
cp -R "$scratch/usr/lib/lazarus/1.6/components/mouseandkeyinput/." "${output%/*}/mouseandkeyinput/"
mv "$output.new" "$output"
