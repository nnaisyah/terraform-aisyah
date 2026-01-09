variable "app_instance_arn" {
  description = "ARN of the App Server EC2 instance"
  type        = string
}

variable "db_instance_arn" {
  description = "ARN of the DB Server EC2 instance"
  type        = string
}

variable "backup_vault_name" {
  description = "Name of the backup vault"
  type        = string
}

variable "backup_plan_name" {
  description = "Name of the backup plan"
  type        = string
}
