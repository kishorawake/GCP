output "ssh_public_key_secret_id" {
  value = google_secret_manager_secret.ssh_public_key.secret_id
}

output "ssh_private_key_secret_id" {
  value = google_secret_manager_secret.ssh_private_key.secret_id
}