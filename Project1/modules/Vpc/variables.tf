variable "subnet_configs" {
  type = list(object({
    name                      = string
    cidr                      = string
    private_ip_google_access  = bool
  }))
}

variable "vpc_name" {
  type = string
}
variable "region" {
  type = string
}