#!/bin/bash

# Update system
apt-get update
apt-get upgrade -y

# Create RKE2 config directory
mkdir -p /etc/rancher/rke2

# Create RKE2 config file
cat > /etc/rancher/rke2/config.yaml << EOF
token: ${worker_token}
tls-san:
  - $(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)
  - $(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
write-kubeconfig-mode: "0644"
EOF

# Install RKE2 server
curl -sfL https://get.rke2.io | sh -

# Enable and start RKE2 server
systemctl enable rke2-server.service
systemctl start rke2-server.service

# Wait for RKE2 to be ready
sleep 60

# Add kubectl and crictl to PATH
echo 'export PATH=$PATH:/var/lib/rancher/rke2/bin' >> /home/ubuntu/.bashrc
echo 'export KUBECONFIG=/etc/rancher/rke2/rke2.yaml' >> /home/ubuntu/.bashrc

# Create symlinks for kubectl
ln -sf /var/lib/rancher/rke2/bin/kubectl /usr/local/bin/kubectl
ln -sf /var/lib/rancher/rke2/bin/crictl /usr/local/bin/crictl

# Set KUBECONFIG for root
export KUBECONFIG=/etc/rancher/rke2/rke2.yaml
export PATH=$PATH:/var/lib/rancher/rke2/bin

# Wait for cluster to be ready
sleep 120

# Install Longhorn
kubectl apply -f https://raw.githubusercontent.com/longhorn/longhorn/v1.12.0/deploy/longhorn.yaml

# Wait for Longhorn pods to be ready
echo "Waiting for Longhorn to be ready..."
kubectl wait --for=condition=ready pod -l app=longhorn-manager -n longhorn-system --timeout=600s

# Wait for storage class to be created
echo "Waiting for Longhorn storage class..."
kubectl wait --for=jsonpath='{.items[0].metadata.name}'=longhorn storageclass --timeout=600s 2>/dev/null || true

# Set Longhorn as default storage class
kubectl patch storageclass longhorn -p '{"metadata":{"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}' --type=merge || echo "Warning: Could not patch storage class"

# Create completion script
kubectl completion bash > /etc/bash_completion.d/kubectl

echo "RKE2 master setup completed!"

