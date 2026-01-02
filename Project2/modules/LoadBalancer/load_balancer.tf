resource "google_compute_health_check" "this" {
  name               = "http-health-check"
  check_interval_sec = 30
  timeout_sec        = 10
  healthy_threshold  = 2
  unhealthy_threshold = 2

  http_health_check {
    request_path = "/"
    port         = 80
  }
}

resource "google_compute_backend_service" "this" {
  name                  = "backend-service"
  protocol              = "HTTP"
  timeout_sec           = 10
  load_balancing_scheme = "EXTERNAL"

  backend {
    group = var.instance_group
  }

  health_checks = [google_compute_health_check.this.self_link]
}

resource "google_compute_url_map" "this" {
  name            = "url-map"
  default_service = google_compute_backend_service.this.self_link
}

resource "google_compute_target_http_proxy" "this" {
  name    = "http-proxy"
  url_map = google_compute_url_map.this.self_link
}

resource "google_compute_global_forwarding_rule" "this" {
  name       = "global-forwarding-rule"
  target     = google_compute_target_http_proxy.this.self_link
  port_range = "80"
}