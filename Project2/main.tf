terraform {
  required_version = ">= 1.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = ">= 4.0"
    }
  }
}


provider "google" {
    project = var.project
    region  = var.region
}

module "SecretManager" {
  source = "./modules/SecretManager"
}

module "Vpc" {
  source = "./modules/Vpc"
  vpc_name = var.vpc_name
  region   = var.region

  subnet_configs = var.subnet_configs
}

module "InstanceGroup" {
  source           = "./modules/InstanceGroup"
  vpc_name         = module.Vpc.vpc_name
  subnet_self_link = module.Vpc.subnet_self_links[0]
  zone             = "${var.region}-a"
  target_size      = 2
}

module "LoadBalancer" {
  source        = "./modules/LoadBalancer"
  instance_group = module.InstanceGroup.instance_group
}

resource "local_file" "inventory" {
  content = templatefile("${path.module}/inventory.tpl", {
    lb_ip = module.LoadBalancer.load_balancer_ip
  })
  filename = "${path.module}/inventory.ini"
}

