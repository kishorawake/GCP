resource "google_compute_instance_template" "this" {
  name         = "instance-template"
  machine_type = var.machine_type

  disk {
    source_image = var.image
    auto_delete  = true
    boot         = true
  }

  network_interface {
    network    = var.vpc_name
    subnetwork = var.subnet_self_link
    access_config {}
  }

  metadata = {
    ssh-keys = "ubuntu:${data.google_secret_manager_secret_version.ssh_public_key.secret_data}"
  }

  service_account {
    scopes = var.service_account_scopes
  }

  tags = var.tags
}

resource "google_compute_instance_group_manager" "this" {
  name               = "instance-group-manager"
  base_instance_name = "vm"
  zone               = var.zone
  target_size        = var.target_size

  version {
    instance_template = google_compute_instance_template.this.self_link
  }

  named_port {
    name = "http"
    port = 80
  }
}

data "google_secret_manager_secret_version" "ssh_public_key" {
  secret  = var.ssh_secret_name
  version = "latest"
}