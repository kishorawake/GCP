variable "ssh_public_key_secret_id" {
  type    = string
  default = "ssh-public-key"
}

variable "ssh_private_key_secret_id" {
  type    = string
  default = "ssh-private-key"
}

variable "ssh_public_key_path" {
  type    = string
  default = "C:/Users/kisho/.ssh/id_rsa.pub"
}

variable "ssh_private_key_path" {
  type    = string
  default = "C:/Users/kisho/.ssh/id_rsa"
}