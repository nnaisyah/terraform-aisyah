resource "aws_backup_vault" "vault" {
  name          = var.backup_vault_name
  force_destroy = true
  tags = {
    Environment = "Dev"
  }
}

resource "aws_backup_plan" "plan" {
  name = var.backup_plan_name

  rule {
    rule_name         = "DailyBackup"
    target_vault_name = aws_backup_vault.vault.name
    schedule          = "cron(0 5 ? * * *)" # daily at 5AM UTC
    lifecycle {
      delete_after = 14
    }
  }
}

resource "aws_iam_role" "backup_role" {
  name = "aisyah-tess-backup-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "backup.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "backup_attach" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
  role       = aws_iam_role.backup_role.name
}

resource "aws_backup_selection" "ec2_selection" {
  name         = "ec2-backup-selection"
  iam_role_arn = aws_iam_role.backup_role.arn
  plan_id      = aws_backup_plan.plan.id

  resources = [
    var.app_instance_arn,
    var.db_instance_arn
  ]
}
