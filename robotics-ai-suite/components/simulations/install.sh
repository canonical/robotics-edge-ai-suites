#/bin/bash -e

sudo snap install lxd --channel=6/stable

lxd init --auto

sudo sysctl net.ipv4.conf.all.forwarding=1

echo "net.ipv4.conf.all.forwarding=1" | sudo tee /etc/sysctl.d/99-forwarding.conf
sudo systemctl restart systemd-sysctl

sudo snap install workshop --classic

