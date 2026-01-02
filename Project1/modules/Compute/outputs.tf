output "load_balancer_ip" {
  value = google_compute_global_forwarding_rule.this.ip_address
}

output "instance_group_managers" {
  value = google_compute_instance_group_manager.this[*].self_link
}