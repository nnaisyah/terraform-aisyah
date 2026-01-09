output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.app_alb.arn
}
output "alb_arn_suffix" { value = aws_lb.app_alb.arn_suffix }

output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = aws_lb.app_alb.dns_name
}

output "target_group_arn" {
  description = "ARN of the ALB Target Group"
  value       = aws_lb_target_group.app_tg.arn
}

output "http_listener_arn" {
  description = "ARN of HTTP listener"
  value       = aws_lb_listener.app_listener.arn
}

output "https_listener_arn" {
  description = "ARN of HTTPS listener"
  value       = aws_lb_listener.https_listener.arn
}
