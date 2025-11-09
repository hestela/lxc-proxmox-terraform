resource "proxmox_lxc" "lxc" {
  provider = proxmox.vmhost
  # Need to manually enable keyctl outside tf
  lifecycle {
    ignore_changes = [features, startup, ostemplate]
  }
  # Debian basically requires nesting
  # Cant change features if unprivileged
  dynamic "features" {
    for_each = var.type == "docker" ? [1] : []
    content {
      nesting = true
    }
  }
  unprivileged    = var.type == "docker" ? true : false
  onboot          = var.onboot
  target_node     = var.node
  hostname        = var.name
  ostemplate      = var.template
  ssh_public_keys = var.pubkey
  password        = var.password
  memory          = var.mem
  swap            = var.swap
  cores           = var.cores
  rootfs {
    storage = var.storage
    size    = var.size
  }
  network {
    name     = "eth0"
    bridge   = "vmbr0"
    ip       = var.static_ip == "" ? "dhcp" : var.static_ip
    gw       = var.gw == "" ? "" : var.gw
    firewall = true
  }
}
