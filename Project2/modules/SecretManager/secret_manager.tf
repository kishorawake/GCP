resource "google_secret_manager_secret" "ssh_public_key" {
  secret_id = var.ssh_public_key_secret_id
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "ssh_public_key" {
  secret      = google_secret_manager_secret.ssh_public_key.id
  secret_data = file(var.ssh_public_key_path)
}

resource "google_secret_manager_secret" "ssh_private_key" {
  secret_id = var.ssh_private_key_secret_id
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "ssh_private_key" {
  secret      = google_secret_manager_secret.ssh_private_key.id
  secret_data = file(var.ssh_private_key_path)
}