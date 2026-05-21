terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "php_app" {
  name = "uts-devops-php:latest"
}

resource "docker_container" "php_container" {
  name  = "terraform-php"
  image = docker_image.php_app.image_id

  ports {
    internal = 80
    external = 8082
  }
}




