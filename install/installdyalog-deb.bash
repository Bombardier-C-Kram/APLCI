#!/bin/bash
sudo apt-get update
# Download Dyalog APL for Linux
curl -L "https://www.dyalog.com/uploads/php/download.dyalog.com/download.php?file=19.0/linux_64_19.0.50027_unicode.x86_64.deb" -o dyalog.deb
sudo apt-get install -y ./dyalog.deb
sudo apt-get clean
# Done