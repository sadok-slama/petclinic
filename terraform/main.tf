
resource "docker_network" "petclinic_network" {
  name = "petclinic-iac-network"
}

resource "docker_volume" "postgres_data" {
  name = "petclinic-iac-postgres-data"
}

resource "docker_image" "postgres" {
  name         = var.postgres_image
  keep_locally = true
}

resource "docker_image" "petclinic" {
  name         = var.petclinic_image
  keep_locally = true
}

resource "docker_container" "postgres" {
  name  = "petclinic-iac-postgres"
  image = docker_image.postgres.image_id

  restart = "unless-stopped"

  env = [
    "POSTGRES_DB=petclinic",
    "POSTGRES_USER=petclinic",
    "POSTGRES_PASSWORD=${var.postgres_password}"
  ]

  ports {
    internal = 5432
    external = var.postgres_port
  }

  networks_advanced {
    name = docker_network.petclinic_network.name
  }

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql"
  }

  healthcheck {
    test         = ["CMD-SHELL", "pg_isready -U petclinic -d petclinic"]
    interval     = "5s"
    timeout      = "3s"
    retries      = 10
    start_period = "20s"
  }

  wait         = true
  wait_timeout = 120
}

resource "docker_container" "petclinic" {
  name  = "petclinic-iac-app"
  image = docker_image.petclinic.image_id

  restart = "unless-stopped"

  env = [
    "SPRING_PROFILES_ACTIVE=postgres",
    "POSTGRES_URL=jdbc:postgresql://petclinic-iac-postgres:5432/petclinic",
    "POSTGRES_USER=petclinic",
    "POSTGRES_PASS=${var.postgres_password}"
  ]

  ports {
    internal = 8080
    external = var.application_port
  }

  networks_advanced {
    name = docker_network.petclinic_network.name
  }

  depends_on = [
    docker_container.postgres
  ]
}
