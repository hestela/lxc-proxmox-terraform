terraform {
  required_providers {
    proxmox = {
      source                = "telmate/proxmox"
      version               = "= 3.0.2-rc05"
      configuration_aliases = [proxmox.vmhost]
    }
  }
}
