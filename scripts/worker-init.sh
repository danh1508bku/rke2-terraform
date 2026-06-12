#!/bin/bash

# Update system
apt-get update
apt-get upgrade -y

# Create RKE2 config directory
mkdir -p /etc/rancher/rke2

# Create RKE2 agent config file
cat > /etc/rancher/rke2/config.yaml << EOF
server: https://${master_ip}:9345
token: ${worker_token}
EOF

# Install RKE2 agent
curl -sfL https://get.rke2.io | INSTALL_RKE2_TYPE="agent" sh -

# Enable RKE2 agent (don't start yet, wait for master to be ready)
systemctl enable rke2-agent.service

# Wait for master to be ready
sleep 180

# Start RKE2 agent
systemctl start rke2-agent.service

# Add kubectl and crictl to PATH
echo 'export PATH=$PATH:/var/lib/rancher/rke2/bin' >> /home/ubuntu/.bashrc

# Create symlinks
ln -sf /var/lib/rancher/rke2/bin/kubectl /usr/local/bin/kubectl
ln -sf /var/lib/rancher/rke2/bin/crictl /usr/local/bin/crictl

echo "RKE2 worker setup completed!"

