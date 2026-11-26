terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.50.0"
    }
  }
}

variable "proxmox_endpoint" {
  description = "URL de l'API Proxmox"
  type        = string
}

variable "proxmox_username" {
  description = "Compte ou jeton utilisé par Terraform"
  type        = string
}

variable "proxmox_password" {
  description = "Secret associé au compte Proxmox"
  type        = string
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Autorise un certificat TLS non vérifié uniquement en laboratoire"
  type        = bool
  default     = false
}

variable "cloud_init_file_id" {
  description = "Identifiant du fichier cloud-init déjà présent dans Proxmox"
  type        = string
}

provider "proxmox" {
  endpoint = var.proxmox_endpoint
  username = var.proxmox_username
  password = var.proxmox_password
  insecure = var.proxmox_insecure
}

resource "proxmox_virtual_environment_vm" "dhcp_server" {
  name      = "dhcp01"
  node_name = "pve01" # Nom de votre nœud Proxmox

  clone {
    vm_id     = 900 # ID de votre template cloud-init (ex: Debian 12 ou Rocky 9)
    full      = true
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  network_device {
    bridge = "vmbr0"
    vlan_id = 50 # VLAN 50 pour les clients / réseaux locaux
  }

  initialization {
    ip_config {
      ipv4 {
        address = "10.0.50.254/24" # Passerelle ou IP fixe du serveur DHCP
        gateway = "10.0.50.1"
      }
    }
    user_data_file_id = var.cloud_init_file_id
  }
}
