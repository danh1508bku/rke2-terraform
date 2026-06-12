output "master_public_ip" {
  description = "Public IP of the master node"
  value       = aws_instance.master.public_ip
}

output "master_private_ip" {
  description = "Private IP of the master node"
  value       = aws_instance.master.private_ip
}

output "worker_public_ip" {
  description = "Public IP of the worker node"
  value       = aws_instance.worker.public_ip
}

output "worker_private_ip" {
  description = "Private IP of the worker node"
  value       = aws_instance.worker.private_ip
}

output "rke2_token" {
  description = "RKE2 cluster token"
  value       = random_password.rke2_token.result
  sensitive   = true
}

output "ssh_command_master" {
  description = "SSH command to connect to master"
  value       = "ssh -i ${var.ssh_private_key_path} ubuntu@${aws_instance.master.public_ip}"
}

output "ssh_command_worker" {
  description = "SSH command to connect to worker"
  value       = "ssh -i ${var.ssh_private_key_path} ubuntu@${aws_instance.worker.public_ip}"
}

output "kubeconfig_command" {
  description = "Command to get kubeconfig from master"
  value       = "scp -i ${var.ssh_private_key_path} ubuntu@${aws_instance.master.public_ip}:/etc/rancher/rke2/rke2.yaml ~/.kube/config"
}
