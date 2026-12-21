#!/bin/bash
set -xeo pipefail
tarball=$1
path=${tarball%.tar.gz}
version=${path/*ytd-/}
scp $tarball root@beta.ytd.kerryb.org:/opt/ytd/
ssh root@beta.ytd.kerryb.org "su - ytd -c 'mkdir releases/$version && tar -C releases/$version -xzf $tarball && rm current && ln -s releases/$version current' && systemctl restart ytd"
