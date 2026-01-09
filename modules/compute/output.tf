output "app_instance_id" { value = aws_instance.app.id }
output "db_instance_id" { value = aws_instance.db.id }
output "bastion_instance_id" { value = aws_instance.bastion.id }

output "app_instance_arn" { value = aws_instance.app.arn }
output "db_instance_arn" { value = aws_instance.db.arn }
