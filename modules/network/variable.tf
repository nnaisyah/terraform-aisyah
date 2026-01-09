# VPC
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "VPC Name"
  type        = string
  default     = "aisyah-tess-tf-vpc"
}

variable "internet_gateway_name" {
  description = "Internet Gateway Name"
  type        = string
  default     = "aisyah-tess-tf-igw"
}

# Subnets (public & private)
variable "public_subnet_cidr_a" { type = string }
variable "public_subnet_cidr_b" { type = string }

variable "private_app_subnet_cidr_a" { type = string }
variable "private_app_subnet_cidr_b" { type = string }

variable "private_db_subnet_cidr_a" { type = string }
variable "private_db_subnet_cidr_b" { type = string }

variable "availability_zone_a" { type = string }
variable "availability_zone_b" { type = string }

variable "public_subnet_name_a" { type = string }
variable "public_subnet_name_b" { type = string }

variable "private_app_subnet_name_a" { type = string }
variable "private_app_subnet_name_b" { type = string }

variable "private_db_subnet_name_a" { type = string }
variable "private_db_subnet_name_b" { type = string }
