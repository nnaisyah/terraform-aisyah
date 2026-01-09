# =========================
# AWS Region
# =========================
variable "region" {
  description = "AWS region for the resources"
  type        = string
}

# =========================
# VPC
# =========================
variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

# =========================
# Internet Gateway & Route Table
# =========================
variable "internet_gateway_name" {
  description = "The name of the Internet Gateway"
  type        = string
}

variable "public_route_table_name" {
  description = "Name for the public route table"
  type        = string
}

# =========================
# Availability Zones
# =========================
variable "availability_zone_a" {
  description = "Availability zone for subnet A"
  type        = string
}

variable "availability_zone_b" {
  description = "Availability zone for subnet B"
  type        = string
}

# =========================
# Subnet CIDRs
# =========================
variable "public_subnet_cidr_a" {
  description = "CIDR block for the public subnet A"
  type        = string
}

variable "public_subnet_cidr_b" {
  description = "CIDR block for the public subnet B"
  type        = string
}

variable "private_app_subnet_cidr_a" {
  description = "CIDR block for the private app subnet A"
  type        = string
}

variable "private_app_subnet_cidr_b" {
  description = "CIDR block for the private app subnet B"
  type        = string
}

variable "private_db_subnet_cidr_a" {
  description = "CIDR block for the private DB subnet A"
  type        = string
}

variable "private_db_subnet_cidr_b" {
  description = "CIDR block for the private DB subnet B"
  type        = string
}

# =========================
# Subnet Names (optional - keep if you use them)
# =========================
variable "public_subnet_name_a" {
  description = "Name for the public subnet A"
  type        = string
  default     = "aisyah-tess-tf-public-a-prod"
}

variable "public_subnet_name_b" {
  description = "Name for the public subnet B"
  type        = string
  default     = "aisyah-tess-tf-public-b-prod"
}

variable "private_app_subnet_name_a" {
  description = "Name for the private app subnet A"
  type        = string
  default     = "aisyah-tess-tf-private-app-a-prod"
}

variable "private_app_subnet_name_b" {
  description = "Name for the private app subnet B"
  type        = string
  default     = "aisyah-tess-tf-private-app-b-prod"
}

variable "private_db_subnet_name_a" {
  description = "Name for the private DB subnet A"
  type        = string
  default     = "aisyah-tess-tf-private-db-a-prod"
}

variable "private_db_subnet_name_b" {
  description = "Name for the private DB subnet B"
  type        = string
  default     = "aisyah-tess-tf-private-db-b-prod"
}

# =========================
# ALB / TLS
# =========================
variable "certificate_arn" {
  description = "SSL Certificate ARN for ALB HTTPS Listener"
  type        = string
}

# =========================
# EC2 Instance Types
# =========================
variable "instance_type_app" {
  description = "EC2 instance type for the app server"
  type        = string
}

variable "instance_type_db" {
  description = "EC2 instance type for the database server"
  type        = string
}

variable "instance_type_bastion" {
  description = "EC2 instance type for the Bastion Host"
  type        = string
}

# =========================
# Key Pair Names
# =========================
variable "key_pair_name" {
  description = "The name of the SSH key pair for EC2 instances"
  type        = string
}

variable "key_pair_name_bastion" {
  description = "The name of the SSH key pair for Bastion Host"
  type        = string
}

# =========================
# IAM Instance Profile
# =========================
variable "iam_instance_profile" {
  description = "IAM Instance Profile for EC2 instances"
  type        = string
}

# =========================
# AMIs
# =========================
variable "ami_id_app" {
  description = "AMI ID for the app EC2 instance"
  type        = string
}

variable "ami_id_db" {
  description = "AMI ID for the database EC2 instance"
  type        = string
}

variable "ami_id_bastion" {
  description = "AMI ID for the Bastion Host EC2 instance"
  type        = string
}

# =========================
# Backup
# =========================
variable "backup_vault_name" {
  description = "Name for the backup vault"
  type        = string
}

variable "backup_plan_name" {
  description = "Name for the backup plan"
  type        = string
}

# =========================
# Alerts (CloudWatch SNS Email)
# =========================
variable "alarm_email" {
  description = "Email address to receive CloudWatch alarm notifications"
  type        = string
}
