variable "name" {
  description = "name for LXC container"
  type        = string
}
variable "type" {
  description = "use case for LXC container"
  type        = string
}
variable "size" {
  type    = string
  default = "4G"
}
variable "mem" {
  type    = number
  default = 512
}
variable "swap" {
  type    = number
  default = 512
}
variable "storage" {
  type = string
}
variable "template" {
  type    = string
  default = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
}
variable "onboot" {
  type    = bool
  default = false
}
variable "node" {
  type = string
}
variable "password" {
  type      = string
  sensitive = true
}
variable "cores" {
  type    = number
  default = 2
}
variable "pubkey" {
  description = "ssh public key"
  type        = string
}
variable "proxmox_api_url" {
  type = string
}
variable "static_ip" {
  type = string
  default = ""
}
variable "gw" {
  type = string
  default = ""
}
