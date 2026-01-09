output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.aisyah_tess_tf_vpc.id
}

output "public_subnet_id_a" {
  description = "ID of public subnet A"
  value       = aws_subnet.public_a.id
}

output "public_subnet_id_b" {
  description = "ID of public subnet B"
  value       = aws_subnet.public_b.id
}

output "private_app_subnet_id_a" {
  description = "ID of private app subnet A"
  value       = aws_subnet.private_app_a.id
}

output "private_app_subnet_id_b" {
  description = "ID of private app subnet B"
  value       = aws_subnet.private_app_b.id
}

output "private_db_subnet_id_a" {
  description = "ID of private DB subnet A"
  value       = aws_subnet.private_db_a.id
}

output "private_db_subnet_id_b" {
  description = "ID of private DB subnet B"
  value       = aws_subnet.private_db_b.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]
}
