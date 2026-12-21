output "node_ips" {
  description = "Public IPv4 addresses of QXV nodes"
  value       = hcloud_server.qxv_node[*].ipv4_address
}

output "node_count" {
  description = "Total number of nodes"
  value       = var.node_count
}
