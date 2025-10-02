output "wordpress_url" {
  description = "The URL to access your WordPress installation."
  value       = "http://localhost:${var.wp_external_port}"
}
