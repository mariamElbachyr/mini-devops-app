terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "app" {
  name         = "mini-devops-app:1.0"
  keep_locally = true
}

resource "docker_container" "app" {
  name  = "mini-devops-app-tf"
  image = docker_image.app.image_id
  must_run = false
}