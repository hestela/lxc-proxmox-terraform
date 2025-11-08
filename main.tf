provider "proxmox" {
  pm_api_url = var.proxmox_api_url
}

resource "proxmox_lxc" "new_unifi" {
  # Have to add keyctl manually in webui
  lifecycle {
    ignore_changes = [features]
  }
  features {
    nesting = true
  }
  onboot          = true
  target_node     = var.proxmox_node
  hostname        = "new-unifi"
  unprivileged    = true
  ostemplate      = "local:vztmpl/debian-12-standard_12.7-1_amd64.tar.zst"
  ssh_public_keys = var.pubkey
  password        = base64decode(var.password)
  memory          = "2048"
  swap            = "512"
  cores           = 2
  cpuunits        = 100
  rootfs {
    storage = "vm-store-zfs"
    size    = "15G"
  }
  network {
    name     = "eth0"
    bridge   = "vmbr0"
    ip       = "dhcp"
    firewall = true
  }
}
