FROM ubuntu:16.04

ARG FPC_DEB_VERSION=3.0.0+dfsg-2

RUN set -eu; \
    dpkg --add-architecture i386; \
    apt-get update; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        binutils python3 libc6-dev:i386 libgcc-5-dev:i386; \
    install -d -o _apt /tmp/fpc-debs; \
    cd /tmp/fpc-debs; \
    set --; \
    for package in fp-compiler fp-units-base fp-units-db fp-units-fcl \
        fp-units-fv fp-units-gfx fp-units-gtk2 fp-units-i386 fp-units-math \
        fp-units-misc fp-units-multimedia fp-units-net fp-units-rtl fp-utils; do \
        set -- "$@" "$package-3.0.0:i386=$FPC_DEB_VERSION"; \
    done; \
    apt-get download "$@"; \
    for package in ./*.deb; do dpkg-deb --extract "$package" /; done; \
    fpcmkcfg-3.0.0 -0 -d 'basepath=/usr/lib/fpc/$fpcversion' \
        -d 'gcclibpath=-Fl/usr/lib/gcc/i686-linux-gnu/5' -o /etc/fpc.cfg; \
    printf '%s\n' '-Fl/usr/lib/$fpctarget-*' >> /etc/fpc.cfg; \
    sed -i '/^# MS Windows .rc resource compiler$/d; /^-FC/d' /etc/fpc.cfg; \
    ln -s /usr/bin/fpc-3.0.0 /usr/bin/fpc; \
    ln -s /usr/lib/fpc/3.0.0/ppc386 /usr/bin/ppc386; \
    ln -s /usr/bin/fpcres-3.0.0 /usr/bin/fpcres; \
    cd /; \
    rm -rf /tmp/fpc-debs /var/lib/apt/lists/*

WORKDIR /workspace
ENTRYPOINT ["/usr/bin/fpc"]

# LCL, LazUtils and the GTK2 widgetset compiled for the i386 FPC package.
RUN set -eu; \
    apt-get update; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        libgtk2.0-dev:i386 libglu1-mesa-dev:i386 libxxf86vm-dev:i386 libxtst-dev:i386 zlib1g-dev:i386; \
    install -d -o _apt /tmp/lcl-debs; \
    cd /tmp/lcl-debs; \
    apt-get download lcl-units-1.6:i386=1.6+dfsg-1 lcl-gtk2-1.6:i386=1.6+dfsg-1; \
    for package in ./*.deb; do dpkg-deb --extract "$package" /; done; \
    cd /; \
    rm -rf /tmp/lcl-debs /var/lib/apt/lists/*
