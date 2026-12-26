#!/bin/bash
sed -i '$a src-git helloworld https://github.com/fw876/helloworld.git' feeds.conf.default
sed -i '$a src-git lucky https://github.com/gdy666/luci-app-lucky.git;main' feeds.conf.default
