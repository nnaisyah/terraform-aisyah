variable "app_instance_id" { type = string }
variable "alb_arn_suffix" { type = string }

variable "alarm_email" {
  type    = string
  default = null
}

