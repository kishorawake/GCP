variable "machine_type" {
  type    = string
  default = "e2-medium"
}

variable "image" {
  type    = string
  default = "ubuntu-os-cloud/ubuntu-2204-lts"
}

variable "vpc_name" {
  type = string
}

variable "subnet_self_link" {
  type = string
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

variable "target_size" {
  type    = number
  default = 2
}

variable "service_account_scopes" {
  type    = list(string)
  default = ["https://www.googleapis.com/auth/cloud-platform"]
}

variable "tags" {
  type    = list(string)
  default = ["web-server"]
}

variable "ssh_public_key_path" {
  type    = string
  default = "C:/Users/kisho/.ssh/id_rsa.pub"
}