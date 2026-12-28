#!/bin/bash
set -xeo pipefail
tarball=$1
path=${tarball%.tar.gz}
version=${path/*ytd-/}
scp $tarball root@ytd.kerryb.org:/opt/ytd/
ssh root@ytd.kerryb.org "su - ytd -c 'mkdir releases/$version && tar -C releases/$version -xzf $tarball && rm current && ln -s releases/$version current' && systemctl restart ytd && ls -dt ~ytd/releases/ | tail -n +5 | xargs rm -rf"
