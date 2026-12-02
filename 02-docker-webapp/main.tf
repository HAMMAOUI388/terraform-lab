terraform {
  required_version = ">=1.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~>4.0"
    }
  }

}

provider "docker" {
  host = var.docker_host
}

#download the nginx image 
resource "docker_image" "nginx" {
  name         = var.nginx_image
  keep_locally = true
}

#create an isolated docker network
resource "docker_network" "webapp_network" {
  name   = "terraform-webapp-network"
  driver = "bridge"
}

#create the web application container
resource "docker_container" "webapp" {
  name  = var.container_name
  image = docker_image.nginx.image_id
  ports {
    internal = 80
    external = var.host_port
  }
  volumes {
    host_path      = abspath("${path.module}/app/index.html")
    container_path = "/usr/share/nginx/html/index.html"
    read_only      = true
  }
  networks_advanced {
    name = docker_network.webapp_network.name
  }
}