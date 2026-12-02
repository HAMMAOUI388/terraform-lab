variable "docker_host" {
  description = "Docker demon connection"
  type        = string
  default     = "unix:///var/run/docker.sock"
}

variable "container_name" {
  description = "name of the web application container"
  type        = string
  default     = "terraform-nginx-webapp"
}

variable "host_port" {
  description = "port exposed on the host machine"
  type        = number
  default     = 8080
}

variable "nginx_image" {
  description = "nginx docker image"
  type        = string
  default     = "nginx:alpine"
}
