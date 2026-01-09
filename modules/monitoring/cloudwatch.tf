# KMS Key for CloudWatch Logs (fix tfsec: aws-cloudwatch-log-group-customer-key)
resource "aws_kms_key" "cw_logs_kms" {
  description             = "KMS key for CloudWatch Logs"
  deletion_window_in_days = 7
  enable_key_rotation     = true
}

resource "aws_kms_alias" "cw_logs_kms_alias" {
  name          = "alias/cw-logs-kms"
  target_key_id = aws_kms_key.cw_logs_kms.key_id
}

# CloudWatch Log Group (now encrypted)
resource "aws_cloudwatch_log_group" "app_logs" {
  name              = "/aisyah/app"
  retention_in_days = 14
  kms_key_id        = aws_kms_key.cw_logs_kms.arn
}

# SNS Topic for CloudWatch Alarms (already encrypted with AWS-managed SNS key)
resource "aws_sns_topic" "cloudwatch_alerts" {
  name              = "aisyah-tess-tf-alerts"
  kms_master_key_id = "alias/aws/sns"
}

# Email Subscription
resource "aws_sns_topic_subscription" "email_alert" {
  topic_arn = aws_sns_topic.cloudwatch_alerts.arn
  protocol  = "email"
  endpoint  = var.alarm_email
}

# EC2 Alarm (CPU > 70%)  ✅ FIX dimensions to InstanceId
resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = "AppServerHighCPU"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 70
  alarm_description   = "Trigger if CPU > 70% for 10 minutes"
  treat_missing_data  = "notBreaching"

  alarm_actions = [aws_sns_topic.cloudwatch_alerts.arn]
  ok_actions    = [aws_sns_topic.cloudwatch_alerts.arn]

  dimensions = {
    InstanceId = var.app_instance_id
  }

  tags = {
    Name = "aisyah-tess-tf-alarm-cpu"
  }
}

# ALB Alarm (5XX Errors > 10) ✅ correct: LoadBalancer dimension uses ARN suffix
resource "aws_cloudwatch_metric_alarm" "alb_5xx_high" {
  alarm_name          = "ALB5xxErrorHigh"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "HTTPCode_ELB_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = 300
  statistic           = "Sum"
  threshold           = 10
  alarm_description   = "Trigger if ALB 5XX errors exceed 10 in 5 minutes"
  treat_missing_data  = "notBreaching"

  alarm_actions = [aws_sns_topic.cloudwatch_alerts.arn]
  ok_actions    = [aws_sns_topic.cloudwatch_alerts.arn]

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  tags = {
    Name = "aisyah-tess-tf-alarm-alb-5xx"
  }
}

# CloudWatch Agent Document (NOTE: this one is Linux commands)
resource "aws_ssm_document" "cloudwatch_agent_doc" {
  name          = "CloudWatchAgentDocument"
  document_type = "Command"

  content = jsonencode({
    schemaVersion = "2.2"
    description   = "Install and start CloudWatch Agent"
    mainSteps = [
      {
        action = "aws:runShellScript"
        name   = "setupCloudWatchAgent"
        inputs = {
          runCommand = [
            "sudo yum install -y amazon-cloudwatch-agent",
            "sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -c ssm:AmazonCloudWatch-linux -s"
          ]
        }
      }
    ]
  })
}
