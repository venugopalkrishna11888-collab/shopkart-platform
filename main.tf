terraform {
 required_providers {
  docker = {
source = "kreuzwerker/docker"
version = "~> 3.0"
}
}
}
provider "docker" {}
resource "docker_image" "shopkart" {
name = "shopkart:v1"
 keep_locally = true
}
resource "docker_container" "shopkart" {
image = docker_image.shopkart.image_id
name = "shopkart-app"
ports {
internal = 5000
external = 5000
}
}
