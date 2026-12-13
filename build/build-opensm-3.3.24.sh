#!/bin/sh
# Build upstream OpenSM 3.3.24 into /opt alongside (or instead of) the distro package.
set -e
sudo apt install -y build-essential bison flex autoconf automake libtool libtool-bin pkg-config libibumad-dev
mkdir -p ~/src && cd ~/src
wget -nc https://github.com/linux-rdma/opensm/releases/download/3.3.24/opensm-3.3.24.tar.gz
echo "292449b1282008589ce6cf6a649bb64afabf359d23a8fa4afa38217801256a6a5f06912c9e463c0fdac30039aff9eceb212e8560bf05c7253c4e73080e16072e  opensm-3.3.24.tar.gz" | sha512sum -c -
tar xzf opensm-3.3.24.tar.gz && cd opensm-3.3.24
./autogen.sh
./configure --prefix=/opt/opensm-3.3.24 --localstatedir=/var LDFLAGS="-Wl,-rpath,/opt/opensm-3.3.24/lib"
make -j2
sudo make install
sudo ln -sf /opt/opensm-3.3.24/sbin/opensm  /usr/local/sbin/opensm
sudo ln -sf /opt/opensm-3.3.24/sbin/osmtest /usr/local/sbin/osmtest
ldd /opt/opensm-3.3.24/sbin/opensm | grep -E 'osm|opensm|umad'
