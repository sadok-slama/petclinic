output "petclinic_url" {
  description = "PetClinic application URL"
  value       = "http://localhost:${var.application_port}"
}

output "postgres_container" {
  description = "PostgreSQL container name"
  value       = docker_container.postgres.name
}

output "petclinic_container" {
  description = "PetClinic container name"
  value       = docker_container.petclinic.name
}

output "docker_network" {
  description = "Docker network name"
  value       = docker_network.petclinic_network.name
}
