output "backup_vault_name" {
  description = "Name of the backup vault"
  value       = aws_backup_vault.vault.name
}

output "backup_vault_arn" {
  description = "ARN of the backup vault"
  value       = aws_backup_vault.vault.arn
}

output "backup_plan_name" {
  description = "Name of the backup plan"
  value       = aws_backup_plan.plan.name
}

output "backup_plan_id" {
  description = "ID of the backup plan"
  value       = aws_backup_plan.plan.id
}

output "backup_selection_id" {
  description = "ID of the backup selection"
  value       = aws_backup_selection.ec2_selection.id
}
