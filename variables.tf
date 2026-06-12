variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "public_key" {
  description = "Public key for SSH access"
  type        = string
}

variable "ssh_private_key_path" {
  description = "Local private key path used for SSH commands"
  type        = string
  default     = "~/.ssh/rke2-cluster-key"
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to access the cluster externally"
  type        = list(string)
  default     = ["0.0.0.0/0"]

  validation {
    condition     = length(var.allowed_cidr_blocks) > 0
    error_message = "At least one CIDR block must be specified."
  }
}

variable "enable_external_api_access" {
  description = "Enable external access to Kubernetes API server"
  type        = bool
  default     = true
}

variable "enable_external_nodeport_access" {
  description = "Enable external access to NodePort services"
  type        = bool
  default     = true
}
