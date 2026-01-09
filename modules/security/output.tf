output "app_sg_id" {
  description = "ID of App Server Security Group"
  value       = aws_security_group.app_sg.id
}

output "db_sg_id" {
  description = "ID of Database Server Security Group"
  value       = aws_security_group.db_sg.id
}

output "bastion_sg_id" {
  description = "ID of Bastion Host Security Group"
  value       = aws_security_group.bastion_sg.id
}

output "alb_sg_id" {
  description = "ID of ALB Security Group"
  value       = aws_security_group.alb_sg.id
}
output "web_acl_arn" { value = aws_wafv2_web_acl.web_acl.arn }
