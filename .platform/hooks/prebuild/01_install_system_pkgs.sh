#!/bin/bash
set -e
echo "==> Prebuild: install system deps for native modules (sharp, libvips, build tools)"

yum -y update || true
yum -y groupinstall "Development Tools" || true
yum -y install -y gcc gcc-c++ make python3 || true
yum -y install -y vips vips-devel || true

echo "==> Prebuild finished"
