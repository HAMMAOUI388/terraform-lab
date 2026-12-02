terraform {
  required_version = ">= 1.0"
}

resource "local_file" "devops_lab" {
  filename = "${path.module}/hello.txt"
  content  = "Hello! My first Terraform project."
}