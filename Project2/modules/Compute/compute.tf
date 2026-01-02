resource "google_compute_instance_template" "this" {
  name         = "instance-template-${count.index + 1}"
  machine_type = "e2-medium"
  count        = length(var.subnet_self_links)

  disk {
    source_image = "ubuntu-os-cloud/ubuntu-2204-lts"
    auto_delete  = true
    boot         = true
  }

  network_interface {
    network    = var.vpc_name
    subnetwork = var.subnet_self_links[count.index]
    access_config {}
  }

  metadata = {
    ssh-keys = "ubuntu:${data.google_secret_manager_secret_version.ssh_public_key.secret_data}"
  }

  service_account {
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }

  tags = ["web-server"]
}

resource "google_compute_instance_group_manager" "this" {
  count              = length(var.subnet_self_links)
  name               = "igm-${count.index + 1}"
  base_instance_name = "vm-${count.index + 1}"
  zone               = "${var.region}-a"
  target_size        = 1

  version {
    instance_template = google_compute_instance_template.this[count.index].self_link
  }

  named_port {
    name = "http"
    port = 80
  }
}

resource "google_compute_backend_service" "this" {
  name                  = "backend-service"
  protocol              = "HTTP"
  timeout_sec           = 10
  enable_cdn            = false
  load_balancing_scheme = "EXTERNAL"

  dynamic "backend" {
    for_each = google_compute_instance_group_manager.this
    content {
      group = backend.value.instance_group
    }
  }

  health_checks = [google_compute_http_health_check.this.self_link]
}

resource "google_compute_http_health_check" "this" {
  name               = "http-health-check"
  request_path       = "/"
  check_interval_sec = 30
  timeout_sec        = 10
}

resource "google_compute_target_http_proxy" "this" {
  name    = "http-proxy"
  url_map = google_compute_url_map.this.self_link
}

resource "google_compute_url_map" "this" {
  name            = "url-map"
  default_service = google_compute_backend_service.this.self_link
}

resource "google_compute_global_forwarding_rule" "this" {
  name       = "global-forwarding-rule"
  target     = google_compute_target_http_proxy.this.self_link
  port_range = "80"
}

data "google_secret_manager_secret_version" "ssh_public_key" {
  secret  = "ssh-public-key"
  version = "latest"
}

output "load_balancer_ip" {
  value = google_compute_global_forwarding_rule.this.ip_address
}

output "instance_group_managers" {
  value = google_compute_instance_group_manager.this[*].self_link
}