locals {
  containers = [
    { name = "normal-lxc", size = "4G", type = "normal", onboot = true, mem = 512, cores = 2 },
    { name = "docker-in-lxc", size = "20G", type = "docker", onboot = false, mem = 4096, cores = 2 },
    { name = "static-ip-lxc", size = "4G", type = "normal", onboot = true, mem = 256, cores = 2, static_ip = "192.168.1.123/24", gw = "192.168.1.1" },
  ]
}
provider "proxmox" {
  pm_api_url = var.proxmox_api_url
  alias      = "vmhost"
}

module "lxc" {
  providers = {
    proxmox.vmhost = proxmox.vmhost
  }
  source = "./lxc"
  for_each = {
    for index, data in local.containers :
    data.name => data
  }

  storage         = var.vm_disk_storage
  node            = var.proxmox_node
  type            = each.value.type
  name            = each.value.name
  password        = base64decode(var.password)
  pubkey          = var.pubkey
  size            = each.value.size
  proxmox_api_url = var.proxmox_api_url
  onboot          = each.value.onboot
  mem             = each.value.mem
  cores           = each.value.cores
  static_ip       = try(each.value.static_ip, "")
  gw              = try(each.value.gw, "")
}
