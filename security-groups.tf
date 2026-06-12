# Security group for RKE2 master node
resource "aws_security_group" "rke2_master" {
  name_prefix = "rke2-master-"
  description = "Security group for RKE2 master node"
  vpc_id      = data.aws_vpc.default.id

  # SSH access
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks
  }

  # Longhorn Manager API self
  ingress {
    description = "Longhorn Manager API self"
    from_port   = 9500
    to_port     = 9500
    protocol    = "tcp"
    self        = true
  }

  # Longhorn Engine self
  ingress {
    description = "Longhorn Engine self"
    from_port   = 10000
    to_port     = 12000
    protocol    = "tcp"
    self        = true
  }

  # Longhorn Instance Manager self
  ingress {
    description = "Longhorn Instance Manager self"
    from_port   = 8500
    to_port     = 8500
    protocol    = "tcp"
    self        = true
  }

  # Kubernetes API self
  ingress {
    description = "Kubernetes API self"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    self        = true
  }

  # Kubernetes API external
  ingress {
    description = "Kubernetes API external"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks
  }

  # RKE2 supervisor API self
  ingress {
    description = "RKE2 supervisor API self"
    from_port   = 9345
    to_port     = 9345
    protocol    = "tcp"
    self        = true
  }

  # kubelet metrics self
  ingress {
    description = "kubelet metrics self"
    from_port   = 10250
    to_port     = 10250
    protocol    = "tcp"
    self        = true
  }

  # etcd client port self
  ingress {
    description = "etcd client port self"
    from_port   = 2379
    to_port     = 2379
    protocol    = "tcp"
    self        = true
  }

  # etcd peer port self
  ingress {
    description = "etcd peer port self"
    from_port   = 2380
    to_port     = 2380
    protocol    = "tcp"
    self        = true
  }

  # etcd metrics port self
  ingress {
    description = "etcd metrics port self"
    from_port   = 2381
    to_port     = 2381
    protocol    = "tcp"
    self        = true
  }

  # NodePort range self
  ingress {
    description = "NodePort range self"
    from_port   = 30000
    to_port     = 32767
    protocol    = "tcp"
    self        = true
  }

  # NodePort range external
  ingress {
    description = "NodePort range external"
    from_port   = 30000
    to_port     = 32767
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks
  }

  # Canal CNI VXLAN self
  ingress {
    description = "Canal CNI VXLAN self"
    from_port   = 8472
    to_port     = 8472
    protocol    = "udp"
    self        = true
  }

  # Canal CNI health checks self
  ingress {
    description = "Canal CNI health checks self"
    from_port   = 9099
    to_port     = 9099
    protocol    = "tcp"
    self        = true
  }

  # Canal CNI WireGuard IPv4 self
  ingress {
    description = "Canal CNI WireGuard IPv4 self"
    from_port   = 51820
    to_port     = 51820
    protocol    = "udp"
    self        = true
  }

  # Canal CNI WireGuard IPv6 self
  ingress {
    description = "Canal CNI WireGuard IPv6 self"
    from_port   = 51821
    to_port     = 51821
    protocol    = "udp"
    self        = true
  }

  # All outbound traffic
  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rke2-master-sg"
    Role = "master"
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Security group for RKE2 worker node
resource "aws_security_group" "rke2_worker" {
  name_prefix = "rke2-worker-"
  description = "Security group for RKE2 worker node"
  vpc_id      = data.aws_vpc.default.id

  # SSH access
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks
  }

  # Longhorn Manager API self
  ingress {
    description = "Longhorn Manager API self"
    from_port   = 9500
    to_port     = 9500
    protocol    = "tcp"
    self        = true
  }

  # Longhorn Engine self
  ingress {
    description = "Longhorn Engine self"
    from_port   = 10000
    to_port     = 12000
    protocol    = "tcp"
    self        = true
  }

  # Longhorn Instance Manager self
  ingress {
    description = "Longhorn Instance Manager self"
    from_port   = 8500
    to_port     = 8500
    protocol    = "tcp"
    self        = true
  }

  # Kubernetes API self
  ingress {
    description = "Kubernetes API self"
    from_port   = 6443
    to_port     = 6443
    protocol    = "tcp"
    self        = true
  }

  # RKE2 supervisor API self
  ingress {
    description = "RKE2 supervisor API self"
    from_port   = 9345
    to_port     = 9345
    protocol    = "tcp"
    self        = true
  }

  # kubelet metrics self
  ingress {
    description = "kubelet metrics self"
    from_port   = 10250
    to_port     = 10250
    protocol    = "tcp"
    self        = true
  }

  # NodePort range self
  ingress {
    description = "NodePort range self"
    from_port   = 30000
    to_port     = 32767
    protocol    = "tcp"
    self        = true
  }

  # NodePort range external
  ingress {
    description = "NodePort range external"
    from_port   = 30000
    to_port     = 32767
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidr_blocks
  }

  # Canal CNI VXLAN self
  ingress {
    description = "Canal CNI VXLAN self"
    from_port   = 8472
    to_port     = 8472
    protocol    = "udp"
    self        = true
  }

  # Canal CNI health checks self
  ingress {
    description = "Canal CNI health checks self"
    from_port   = 9099
    to_port     = 9099
    protocol    = "tcp"
    self        = true
  }

  # Canal CNI WireGuard IPv4 self
  ingress {
    description = "Canal CNI WireGuard IPv4 self"
    from_port   = 51820
    to_port     = 51820
    protocol    = "udp"
    self        = true
  }

  # Canal CNI WireGuard IPv6 self
  ingress {
    description = "Canal CNI WireGuard IPv6 self"
    from_port   = 51821
    to_port     = 51821
    protocol    = "udp"
    self        = true
  }

  # All outbound traffic
  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rke2-worker-sg"
    Role = "worker"
  }

  lifecycle {
    create_before_destroy = true
  }
}

# =========================
# Cross security group rules
# Master receives from worker
# =========================

resource "aws_security_group_rule" "master_longhorn_manager_from_worker" {
  type                     = "ingress"
  description              = "Longhorn Manager API from worker"
  from_port                = 9500
  to_port                  = 9500
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_longhorn_engine_from_worker" {
  type                     = "ingress"
  description              = "Longhorn Engine from worker"
  from_port                = 10000
  to_port                  = 12000
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_longhorn_instance_manager_from_worker" {
  type                     = "ingress"
  description              = "Longhorn Instance Manager from worker"
  from_port                = 8500
  to_port                  = 8500
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_kubernetes_api_from_worker" {
  type                     = "ingress"
  description              = "Kubernetes API from worker"
  from_port                = 6443
  to_port                  = 6443
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_rke2_supervisor_from_worker" {
  type                     = "ingress"
  description              = "RKE2 supervisor API from worker"
  from_port                = 9345
  to_port                  = 9345
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_kubelet_from_worker" {
  type                     = "ingress"
  description              = "kubelet metrics from worker"
  from_port                = 10250
  to_port                  = 10250
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_nodeport_from_worker" {
  type                     = "ingress"
  description              = "NodePort range from worker"
  from_port                = 30000
  to_port                  = 32767
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_canal_vxlan_from_worker" {
  type                     = "ingress"
  description              = "Canal CNI VXLAN from worker"
  from_port                = 8472
  to_port                  = 8472
  protocol                 = "udp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_canal_health_from_worker" {
  type                     = "ingress"
  description              = "Canal CNI health checks from worker"
  from_port                = 9099
  to_port                  = 9099
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_wireguard_ipv4_from_worker" {
  type                     = "ingress"
  description              = "Canal CNI WireGuard IPv4 from worker"
  from_port                = 51820
  to_port                  = 51820
  protocol                 = "udp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

resource "aws_security_group_rule" "master_wireguard_ipv6_from_worker" {
  type                     = "ingress"
  description              = "Canal CNI WireGuard IPv6 from worker"
  from_port                = 51821
  to_port                  = 51821
  protocol                 = "udp"
  security_group_id        = aws_security_group.rke2_master.id
  source_security_group_id = aws_security_group.rke2_worker.id
}

# =========================
# Cross security group rules
# Worker receives from master
# =========================

resource "aws_security_group_rule" "worker_longhorn_manager_from_master" {
  type                     = "ingress"
  description              = "Longhorn Manager API from master"
  from_port                = 9500
  to_port                  = 9500
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_longhorn_engine_from_master" {
  type                     = "ingress"
  description              = "Longhorn Engine from master"
  from_port                = 10000
  to_port                  = 12000
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_longhorn_instance_manager_from_master" {
  type                     = "ingress"
  description              = "Longhorn Instance Manager from master"
  from_port                = 8500
  to_port                  = 8500
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_kubernetes_api_from_master" {
  type                     = "ingress"
  description              = "Kubernetes API from master"
  from_port                = 6443
  to_port                  = 6443
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_rke2_supervisor_from_master" {
  type                     = "ingress"
  description              = "RKE2 supervisor API from master"
  from_port                = 9345
  to_port                  = 9345
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_kubelet_from_master" {
  type                     = "ingress"
  description              = "kubelet metrics from master"
  from_port                = 10250
  to_port                  = 10250
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_nodeport_from_master" {
  type                     = "ingress"
  description              = "NodePort range from master"
  from_port                = 30000
  to_port                  = 32767
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_canal_vxlan_from_master" {
  type                     = "ingress"
  description              = "Canal CNI VXLAN from master"
  from_port                = 8472
  to_port                  = 8472
  protocol                 = "udp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_canal_health_from_master" {
  type                     = "ingress"
  description              = "Canal CNI health checks from master"
  from_port                = 9099
  to_port                  = 9099
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_wireguard_ipv4_from_master" {
  type                     = "ingress"
  description              = "Canal CNI WireGuard IPv4 from master"
  from_port                = 51820
  to_port                  = 51820
  protocol                 = "udp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}

resource "aws_security_group_rule" "worker_wireguard_ipv6_from_master" {
  type                     = "ingress"
  description              = "Canal CNI WireGuard IPv6 from master"
  from_port                = 51821
  to_port                  = 51821
  protocol                 = "udp"
  security_group_id        = aws_security_group.rke2_worker.id
  source_security_group_id = aws_security_group.rke2_master.id
}
