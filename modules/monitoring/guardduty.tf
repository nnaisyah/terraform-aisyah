# GuardDuty Detector
resource "aws_guardduty_detector" "main" {
  enable = true
}

# SNS Topic for Alerts
resource "aws_sns_topic" "guardduty_alerts" {
  name              = "guardduty-alerts"
  kms_master_key_id = "alias/aws/sns"
}

# SNS Email Subscription
resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.guardduty_alerts.arn
  protocol  = "email"
  endpoint  = "nik.nuraisyah@ecloudvalley.com"
}
