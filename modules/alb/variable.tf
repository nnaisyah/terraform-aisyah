variable "vpc_id" {
  description = "VPC ID for ALB"
  type        = string
}

variable "alb_sg_id" {
  description = "Security Group ID for ALB"
  type        = string
}

variable "subnet_ids" {
  description = "Subnets for ALB"
  type        = list(string)
}

variable "certificate_arn" {
  description = "ACM certificate ARN for HTTPS listener"
  type        = string
}
variable "target_id" {}

variable "web_acl_arn" {
  type        = string
  description = "WAFv2 Web ACL ARN to associate with the ALB"
}
