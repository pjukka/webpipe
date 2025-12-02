#!/bin/bash
# Build webpipe using system libwebsockets
# Make sure libwebsockets-dev is installed:
#   sudo apt-get install libwebsockets-dev (Debian/Ubuntu)
#   sudo dnf install libwebsockets-devel (Fedora/RHEL)

make

if [ "$1" = "--install" ]; then
  sudo make install
fi
