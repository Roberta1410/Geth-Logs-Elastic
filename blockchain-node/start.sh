#!/bin/bash
/usr/local/bin/geth --config /opt/config.toml \
    --datadir /var/clique/nodTest \
    --mine \
    --unlock "0x6b8AD7466DEebcA2CC731e3A351C60A2aBBB120E" \
    --password /opt/passwordNode.txt \
    --allow-insecure-unlock
