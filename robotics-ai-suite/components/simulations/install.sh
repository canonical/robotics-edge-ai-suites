#!/bin/bash -e


echo "Checking LXD installation status..."
if ! snap list lxd &> /dev/null; then
    echo "LXD not found. Installing LXD (6/stable)..."
    sudo snap install lxd --channel=6/stable
else
    echo "LXD is already installed. Ensuring it is on channel 6/stable..."
    sudo snap refresh lxd --channel=6/stable
fi

sudo lxd init --auto

echo "Installing Workshop..."
sudo snap install workshop --classic

echo "Waiting for network components to settle..."
sleep 5

# Check if the docker firewall chain exists and apply rules to allow traffic through workshopbr0
if sudo nft list chain ip filter DOCKER-USER &> /dev/null; then
    echo "Docker firewall chain detected! Applying workshopbr0 rules..."
    sudo nft insert rule ip filter DOCKER-USER iifname workshopbr0 accept
    sudo nft insert rule ip filter DOCKER-USER oifname workshopbr0 ct state related,established accept
fi

echo "Setup finished successfully!"
