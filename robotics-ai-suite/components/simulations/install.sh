#!/bin/bash -e

echo "Installing and initializing LXD..."
sudo snap install lxd --channel=6/stable
sudo lxd init --auto

echo "Installing Workshop..."
sudo snap install workshop --classic

echo "Waiting for network components to settle..."
sleep 5

# Check if the DOCKER-USER chain actually exists in nftables
if sudo nft list chain ip filter DOCKER-USER &> /dev/null; then
    echo "Applying nftables rules for workshopbr0..."
    echo "==> Docker firewall chain detected! Applying workshopbr0 rules..."
    sudo nft insert rule ip filter DOCKER-USER iifname workshopbr0 accept
    sudo nft insert rule ip filter DOCKER-USER oifname workshopbr0 ct state related,established accept
else
    echo "==> Docker chain not detected. Skipping nftables modifications."
fi

echo "Setup finished successfully!"
