variable "region" {
  description = "Región por defecto para los recursos"
  type        = string
  default     = "us-east-1"
}

variable "ami" {
  description = "AMI de la instancia"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instancia"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Nombre de la llave SSH"
  type        = string
}

variable "db_password" {
  description = "Contraseña para la base de datos"
  type        = string
  sensitive   = true
}

variable "security_group_id" {
  description = "ID del Security Group seguro"
  type        = string
}
