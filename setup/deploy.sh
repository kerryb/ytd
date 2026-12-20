#!/bin/bash
set -xeo pipefail
tarball=$1
release=${tarball%tar.gz}
version=${release#ytd-}
scp $tarball root@ytd2.kerryb.org:/opt/ytd/
ssh root@ytd2.kerryb.org "su - ytd -c 'mkdir releases/$version && tar -C releases/$version -xzf $tarball && rm current && ln -s releases/$version current' && systemctl restart ytd"
