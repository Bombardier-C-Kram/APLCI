#!/bin/bash
# Detect architecture
if [[ $(uname -m) == "arm64" ]]; then
    DYALOG_URL="https://www.dyalog.com/uploads/php/download.dyalog.com/download.php?file=19.0/macarm_64_19.0.50027_unicode.pkg"
else
    DYALOG_URL="https://www.dyalog.com/uploads/php/download.dyalog.com/download.php?file=19.0/mac_64_19.0.50027_unicode.pkg"
fi

# Download and install Dyalog APL
curl -L "$DYALOG_URL" -o dyalog.pkg
sudo installer -pkg dyalog.pkg -target /