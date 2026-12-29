#!/usr/bin/env bash

set -xeuo pipefail

tmpdir=$(mktemp -d)
pwd=$(pwd)
cd "$tmpdir"

rustdesk_ver="1.5.5"
rustdesk_sha256="0173b9749837c4a8cd6cf76de70788702d190189fbbb14b88cdcaf9ab3a5ca0e"
rustdesk_url="https://github.com/rustdesk/rustdesk/releases/download/$rustdesk_ver/rustdesk-$rustdesk_ver-0.x86_64.rpm"
curl -sSL "$rustdesk_url" -o rustdesk.rpm
echo "$rustdesk_sha256  rustdesk.rpm" | sha256sum --check

dnf install -y ./rustdesk.rpm pipewire-gstreamer

cd "$pwd"
rm -rf "$tmpdir"

systemctl disable rustdesk.service
