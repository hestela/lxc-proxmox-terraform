variable "proxmox_api_url" {
  description = "Proxmox API URL"
  type        = string
  default     = "https://pve01.cloud.local:8006/api2/json"
}

variable "proxmox_node" {
  description = "Proxmox node name"
  type        = string
  default     = "pve01"
}

variable "vm_disk_storage" {
  description = "Storage pool for container disks"
  type        = string
  default     = "local-lvm"
}

variable "pubkey" {
  description = "SSH public key"
  type        = string
}

variable "password" {
  description = "base64 encoded Container root password"
  type        = string
  sensitive   = true
}
