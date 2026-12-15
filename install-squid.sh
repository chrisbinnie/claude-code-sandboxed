#!/bin/bash

# Debian derivatives

apt install squid -y

systemctl disable --now squid

ss -ltnp | grep 3128
