output "webapp_url" {
  description = "URL of the web application"
  value       = "http://localhost:${var.host_port}"
}

output "container_name" {
  description = "name of the created container"
  value       = docker_container.webapp.name
}