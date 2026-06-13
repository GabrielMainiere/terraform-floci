variable "project_name" {
  description = "Nome base usado nos recursos"
  type        = string
  default     = "floci-api"
}

variable "aws_region" {
  description = "Região aws"
  type        = string
  default     = "us-east-1"
}

variable "api_port" {
  description = "Porta da API"
  type        = number
  default     = 3000
}

variable "gateway_port" {
  description = "Porta do gateway"
  type        = number
  default     = 8080
}

variable "floci_ec2_ssh_port" {
  description = "Porta SSH exposta pelo container EC2"
  type        = number
  default     = 2200
}

variable "db_name" {
  description = "Nome do banco"
  type        = string
  default     = "apidb"
}

variable "db_username" {
  description = "Usuario do banco"
  type        = string
  default     = "apiuser"
}

variable "db_password" {
  description = "Senha do banco"
  type        = string
  default     = "apipassword"
  sensitive   = true
}
