#!/bin/bash
# Basic UFW firewall configuration: allow SSH, deny HTTP
sudo ufw --force reset
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp  #allow SSH first, so enabling the firewall can't lock us out
sudo ufw deny 80/tcp  #deny HTTP
sudo ufw --force enable
sudo ufw status verbose
