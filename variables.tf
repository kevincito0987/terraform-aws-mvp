variable "aws_region" {
  description = "Región de AWS"
  type        = string
  default     = "us-east-2"
}

variable "vpc_name" {
  description = "Prefijo de nombre para las etiquetas de las instancias"
  type        = string
  default     = "epam-lab-vpc"
}

variable "instance_type" {
  description = "Tipo de instancia EC2 para las pruebas del laboratorio"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "Cantidad de instancias EC2 a crear con count"
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 1
    error_message = "instance_count debe ser al menos 1."
  }
}

variable "subnet_id" {
  description = "ID de una subred existente en la región configurada (por ejemplo, subnet-0123456789abcdef0)"
  type        = string

  validation {
    condition     = can(regex("^subnet-[0-9a-f]+$", var.subnet_id))
    error_message = "subnet_id debe tener el formato de un ID de subred de AWS, por ejemplo subnet-0123456789abcdef0."
  }
}

variable "ami_id" {
  description = "ID de una AMI Ubuntu 24.04 x86_64 válida en la región configurada (por ejemplo, ami-0123456789abcdef0)"
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-f]+$", var.ami_id))
    error_message = "ami_id debe tener el formato de un ID de AMI de AWS, por ejemplo ami-0123456789abcdef0."
  }
}