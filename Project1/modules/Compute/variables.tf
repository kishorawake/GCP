variable "vpc_name" {
  type = string
}

variable "region" {
  type = string
}

variable "subnet_self_links" {
  type = list(string)
}

variable "ssh_public_key_path" {
  type    = string
  default = "C:/Users/kisho/.ssh/id_rsa.pub"
}