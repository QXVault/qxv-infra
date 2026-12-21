variable "hcloud_token" {
  description = "Hetzner Cloud API token"
  type        = string
  sensitive   = true
}

variable "ssh_public_key" {
  description = "SSH public key for deployer access"
  type        = string
}

variable "node_count" {
  description = "Number of QXV nodes"
  type        = number
  default     = 15
}

variable "server_type" {
  description = "Hetzner server type"
  type        = string
  default     = "cpx41"
}

variable "locations" {
  description = "Hetzner locations (cycle through)"
  type        = list(string)
  default     = ["fsn1", "nbg1", "hel1"]
}
