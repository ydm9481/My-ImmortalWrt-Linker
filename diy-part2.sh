#!/bin/bash
mkdir -p files/root files/etc/uci-defaults
curl -L -o files/root/linker_v0.7.21_openwrt_amd64.apk https://github.com/chenhg5/linker/releases/download/v0.7.21/linker_v0.7.21_openwrt_amd64.apk
cat > files/etc/uci-defaults/99-install-linker <<'EOS'
#!/bin/sh
apk add --allow-untrusted /root/linker_v0.7.21_openwrt_amd64.apk && rm -f /root/linker_v0.7.21_openwrt_amd64.apk
exit 0
EOS
chmod +x files/etc/uci-defaults/99-install-linker
ls -lh files/root/
