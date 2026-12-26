#!/bin/bash
set -e
mkdir -p files/root files/etc/uci-defaults
curl -fL -o files/root/linker_v0.7.21_openwrt_amd64.apk https://github.com/chenhg5/linker/releases/download/v0.7.21/linker_v0.7.21_openwrt_amd64.apk
echo "076ca6196863a155ce617300336092c479c329cdf0a1c7272f76741259453982  files/root/linker_v0.7.21_openwrt_amd64.apk" | sha256sum -c -
cat > files/etc/uci-defaults/99-install-linker <<'EOS'
#!/bin/sh
[ -f /root/linker_v0.7.21_openwrt_amd64.apk ] || exit 0
apk update || true
if apk add --allow-untrusted /root/linker_v0.7.21_openwrt_amd64.apk; then
  rm -f /root/linker_v0.7.21_openwrt_amd64.apk
  exit 0
fi
exit 1
EOS
chmod +x files/etc/uci-defaults/99-install-linker
ls -lh files/root/
