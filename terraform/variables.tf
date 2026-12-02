variable "petclinic_image" {
  description = "PetClinic Docker image"
  type        = string
  default     = "sadokslamaesprit/petclinic:latest"
}

variable "postgres_image" {
  description = "PostgreSQL Docker image"
  type        = string
  default     = "postgres:18.4"
}

variable "application_port" {
  description = "Host port exposed for PetClinic"
  type        = number
  default     = 8083
}

variable "postgres_port" {
  description = "Host port exposed for PostgreSQL"
  type        = number
  default     = 5433
}

variable "postgres_password" {
  description = "PostgreSQL password"
  type        = string
  sensitive   = true
}
