# AWS Region
variable "region" {
  description = "AWS region for the resources"
  type        = string

}

# VPC ID for various resources
variable "vpc_id" {
  description = "VPC ID for all resources"
  type        = string
}

# VPC Name
variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
  default     = "aisyah-tess-tf-vpc"
}

# VPC CIDR
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# Internet Gateway Name
variable "internet_gateway_name" {
  description = "The name of the Internet Gateway"
  type        = string
  default     = "aisyah-tess-tf-igw"
}

# Public Route Table Name
variable "public_route_table_name" {
  description = "Name for the public route table"
  type        = string
  default     = "aisyah-tess-tf-public-rt"
}

# Public Subnet CIDR Blocks
variable "public_subnet_cidr_a" {
  description = "CIDR block for the public subnet A"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_cidr_b" {
  description = "CIDR block for the public subnet B"
  type        = string
  default     = "10.0.2.0/24"
}

# Private Subnet CIDR Blocks (App)
variable "private_app_subnet_cidr_a" {
  description = "CIDR block for the private app subnet A"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_app_subnet_cidr_b" {
  description = "CIDR block for the private app subnet B"
  type        = string
  default     = "10.0.4.0/24"
}

# Private Subnet CIDR Blocks (DB)
variable "private_db_subnet_cidr_a" {
  description = "CIDR block for the private DB subnet A"
  type        = string
  default     = "10.0.5.0/24"
}

variable "private_db_subnet_cidr_b" {
  description = "CIDR block for the private DB subnet B"
  type        = string
  default     = "10.0.6.0/24"
}

# Availability Zones
variable "availability_zone_a" {
  description = "Availability zone for subnet A"
  type        = string
  default     = "ap-southeast-1a"
}

variable "availability_zone_b" {
  description = "Availability zone for subnet B"
  type        = string
  default     = "ap-southeast-1b"
}

# Subnet Names
variable "public_subnet_name_a" {
  description = "Name for the public subnet A"
  type        = string
  default     = "aisyah-tess-tf-public-a"
}

variable "public_subnet_name_b" {
  description = "Name for the public subnet B"
  type        = string
  default     = "aisyah-tess-tf-public-b"
}

variable "private_app_subnet_name_a" {
  description = "Name for the private app subnet A"
  type        = string
  default     = "aisyah-tess-tf-private-app-a"
}

variable "private_app_subnet_name_b" {
  description = "Name for the private app subnet B"
  type        = string
  default     = "aisyah-tess-tf-private-app-b"
}

variable "private_db_subnet_name_a" {
  description = "Name for the private DB subnet A"
  type        = string
  default     = "aisyah-tess-tf-private-db-a"
}

variable "private_db_subnet_name_b" {
  description = "Name for the private DB subnet B"
  type        = string
  default     = "aisyah-tess-tf-private-db-b"
}

# Subnet IDs for Load Balancer
variable "subnet_ids" {
  description = "List of subnet IDs for the load balancer"
  type        = list(string)
}

# SSL Certificate ARN for ALB HTTPS Listener
variable "certificate_arn" {
  description = "SSL Certificate ARN for ALB HTTPS Listener"
  type        = string
}

# Instance Type for EC2 Instances (App Server)
variable "instance_type_app" {
  description = "EC2 instance type for the app server"
  type        = string
  default     = "t3.micro"
}

# Instance Type for EC2 Instances (DB Server)
variable "instance_type_db" {
  description = "EC2 instance type for the database server"
  type        = string
  default     = "t3.xlarge"
}

# Instance Type for EC2 Instances (Bastion Host)
variable "instance_type_bastion" {
  description = "EC2 instance type for the Bastion Host"
  type        = string
  default     = "t3.micro"
}

# Key Pair Name for EC2 Instances
variable "key_pair_name" {
  description = "The name of the SSH key pair for EC2 instances"
  type        = string
}

# Key Pair Name for Bastion Host
variable "key_pair_name_bastion" {
  description = "The name of the SSH key pair for Bastion Host"
  type        = string
}

# IAM Instance Profile for EC2 Instances
variable "iam_instance_profile" {
  description = "IAM Instance Profile for EC2 instances"
  type        = string
  default     = "SSMAgentManagedInstanceCore"
}

# AMI ID for EC2 Instances (App Server)
variable "ami_id_app" {
  description = "AMI ID for the app EC2 instance"
  type        = string
}

# AMI ID for EC2 Instances (DB Server)
variable "ami_id_db" {
  description = "AMI ID for the database EC2 instance"
  type        = string
}

# AMI ID for EC2 Instances (Bastion Host)
variable "ami_id_bastion" {
  description = "AMI ID for the Bastion Host EC2 instance"
  type        = string
}

# Subnet IDs for EC2 Instances
variable "subnet_id_app" {
  description = "Subnet ID for the app EC2 instance"
  type        = string
}

variable "subnet_id_db" {
  description = "Subnet ID for the database EC2 instance"
  type        = string
}

variable "subnet_id_bastion" {
  description = "Subnet ID for the Bastion Host EC2 instance"
  type        = string
}

# Security Group IDs for EC2 Instances
variable "app_security_group_id" {
  description = "Security group ID for the app EC2 instance"
  type        = string
}

variable "db_security_group_id" {
  description = "Security group ID for the database EC2 instance"
  type        = string
}

variable "bastion_security_group_id" {
  description = "Security group ID for the Bastion Host EC2 instance"
  type        = string
}

# Security Group for ALB
variable "alb_security_group_id" {
  description = "Security group ID for ALB"
  type        = string
}

# Email for CloudWatch Alerts
variable "cloudwatch_email" {
  description = "Email address for CloudWatch Alerts"
  type        = string
  default     = "nik.nuraisyah@ecloudvalley.com"
}

# Elastic IP for NAT Gateway
variable "nat_eip_id" {
  description = "Elastic IP ID for NAT Gateway"
  type        = string
}

# Backup Vault Name
variable "backup_vault_name" {
  description = "Name for the backup vault"
  type        = string
  default     = "aisyah-tess-backup-vault"
}

# Backup Plan Name
variable "backup_plan_name" {
  description = "Name for the backup plan"
  type        = string
  default     = "aisyah-tess-backup-plan"
}

variable "alarm_email" {
  type        = string
  description = "Email address to receive CloudWatch alarm notifications"
  default     = "nik.nuraisyah@ecloudvalley.com"
}




