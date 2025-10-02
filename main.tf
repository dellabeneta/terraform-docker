resource "docker_network" "wordpress_network" {
  name = "wordpress_network"
}

resource "docker_volume" "mysql_data" {
  name = "mysql_data"
}

resource "docker_volume" "wordpress_data" {
  name = "wordpress_data"
}

resource "docker_container" "mysql" {
  name  = "mysql-db"
  image = "mysql:8.0"

  networks_advanced {
    name = docker_network.wordpress_network.name
  }

  env = [
    "MYSQL_ROOT_PASSWORD=${var.db_root_password}",
    "MYSQL_DATABASE=${var.db_name}",
    "MYSQL_USER=${var.db_user}",
    "MYSQL_PASSWORD=${var.db_password}"
  ]

  volumes {
    volume_name    = docker_volume.mysql_data.name
    container_path = "/var/lib/mysql"
  }
}

resource "docker_container" "wordpress" {
  name  = "wordpress"
  image = "wordpress:latest"

  networks_advanced {
    name = docker_network.wordpress_network.name
  }

  ports {
    internal = 80
    external = var.wp_external_port
  }

  env = [
    "WORDPRESS_DB_HOST=mysql-db:3306",
    "WORDPRESS_DB_USER=${var.db_user}",
    "WORDPRESS_DB_PASSWORD=${var.db_password}",
    "WORDPRESS_DB_NAME=${var.db_name}"
  ]

  volumes {
    volume_name    = docker_volume.wordpress_data.name
    container_path = "/var/www/html"
  }

  depends_on = [docker_container.mysql]
}
