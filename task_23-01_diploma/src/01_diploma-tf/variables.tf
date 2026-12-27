variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/terraform-yc.pub"
}

variable "node_password" {
  description = "SSH password for ubuntu user on k8s nodes"
  type        = string
  sensitive   = true
}