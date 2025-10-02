variable "db_root_password" {
  description = "Root password for the MySQL database."
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Password for the WordPress database user."
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Name of the WordPress database."
  type        = string
  default     = "wordpress_db"
}

variable "db_user" {
  description = "Username for the WordPress database."
  type        = string
  default     = "wordpress_user"
}

variable "wp_external_port" {
  description = "The external port to map to the WordPress container's port 80."
  type        = number
  default     = 8080
}
