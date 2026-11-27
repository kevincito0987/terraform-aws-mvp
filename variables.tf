variable "aws_region" {
  description = "Región de AWS"
  type        = string
  default     = "us-east-2"
}

variable "vpc_name" {
  description = "Prefijo de nombre para las etiquetas y recursos"
  type        = string
  default     = "epam-lab-vpc"
}

variable "vpc_id" {
  description = "ID de la VPC existente en us-east-2"
  type        = string
  default     = "vpc-03648d0a1926419fd"

  validation {
    condition     = can(regex("^vpc-[0-9a-f]+$", var.vpc_id))
    error_message = "vpc_id debe tener el formato vpc-xxxxxxxxxxxxxxxxx."
  }
}

variable "subnet_ids" {
  description = "Lista de IDs de subredes existentes en us-east-2 para el Classic ELB y las instancias"
  type        = list(string)
  default     = ["subnet-05855113ce208c296", "subnet-0acf29f39ccbb1053"]

  validation {
    condition     = length(var.subnet_ids) >= 1 && alltrue([for s in var.subnet_ids : can(regex("^subnet-[0-9a-f]+$", s))])
    error_message = "subnet_ids debe contener al menos un ID de subred válido (subnet-...). "
  }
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

variable "ami_id" {
  description = "ID de una AMI Ubuntu 24.04 x86_64 válida en la región configurada"
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-f]+$", var.ami_id))
    error_message = "ami_id debe tener el formato de un ID de AMI de AWS, por ejemplo ami-0123456789abcdef0."
  }
}

variable "elb_security_group_id" {
  description = "ID opcional de un Security Group existente para el Classic ELB; si queda vacío, Terraform intenta crearlo"
  type        = string
  default     = ""
}