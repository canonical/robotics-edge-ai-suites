#!/bin/bash -e

echo "Installing and initializing LXD..."
sudo snap install lxd --channel=6/stable
sudo lxd init --auto

echo "Installing Workshop..."
sudo snap install workshop --classic

echo "Waiting for network components to settle..."
sleep 5

echo "Applying nftables rules for workshopbr0..."
sudo nft insert rule ip filter DOCKER-USER iifname workshopbr0 accept
sudo nft insert rule ip filter DOCKER-USER oifname workshopbr0 ct state related,established accept

echo "Setup finished successfully!"
