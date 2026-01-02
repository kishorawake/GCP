// Network module - creates VPC, subnets and basic firewall rules
resource "google_compute_network" "vpc_network" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  count                     = length(var.subnet_configs)
  name                      = var.subnet_configs[count.index].name
  ip_cidr_range             = var.subnet_configs[count.index].cidr
  region                    = var.region
  network                   = google_compute_network.vpc_network.id
  private_ip_google_access  = var.subnet_configs[count.index].private_ip_google_access
}

resource "google_compute_firewall" "firewall_rules" {
  name    = "${var.vpc_name}-allow-internal"
  network = google_compute_network.vpc_network.id

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = ["10.0.0.0/8"]
  
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.vpc_name}-allow-ssh"
  network = google_compute_network.vpc_network.id

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
}