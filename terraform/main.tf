terraform {
  required_version = ">= 1.6"
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.48"
    }
  }
}

provider "hcloud" {
  token = var.hcloud_token
}

resource "hcloud_ssh_key" "deployer" {
  name       = "qxv-deployer"
  public_key = var.ssh_public_key
}

resource "hcloud_server" "qxv_node" {
  count       = var.node_count
  name        = "qxv-node-${count.index}"
  server_type = var.server_type
  image       = "ubuntu-24.04"
  location    = element(var.locations, count.index % length(var.locations))
  ssh_keys    = [hcloud_ssh_key.deployer.id]

  labels = {
    project = "qxv"
    role    = "node"
  }
}

resource "hcloud_firewall" "qxv_node" {
  name = "qxv-node-fw"

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "22"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "30333"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "9944"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "8080-8087"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "9090"
    source_ips = ["0.0.0.0/0", "::/0"]
  }
}
