// Create VPC
resource "aws_vpc" "aisyah_tess_tf_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

// Internet Gateway
resource "aws_internet_gateway" "aisyah_tess_tf_igw" {
  vpc_id = aws_vpc.aisyah_tess_tf_vpc.id

  tags = {
    Name = var.internet_gateway_name
  }
}

# --- KMS for Flow Logs ---
resource "aws_kms_key" "vpc_flowlogs" {
  description             = "KMS key for VPC Flow Logs"
  deletion_window_in_days = 7
  enable_key_rotation     = true
}

resource "aws_kms_alias" "vpc_flowlogs" {
  name          = "alias/vpc-flowlogs-kms"
  target_key_id = aws_kms_key.vpc_flowlogs.key_id
}

# --- CloudWatch Log Group for Flow Logs ---
resource "aws_cloudwatch_log_group" "vpc_flowlogs" {
  name              = "/aws/vpc/flowlogs/${aws_vpc.aisyah_tess_tf_vpc.id}"
  retention_in_days = 14
  kms_key_id        = aws_kms_key.vpc_flowlogs.arn
}

# --- IAM Role for VPC Flow Logs ---
data "aws_iam_policy_document" "vpc_flowlogs_assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["vpc-flow-logs.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "vpc_flowlogs_role" {
  name               = "aisyah-vpc-flowlogs-role"
  assume_role_policy = data.aws_iam_policy_document.vpc_flowlogs_assume_role.json
}

data "aws_iam_policy_document" "vpc_flowlogs_policy" {
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
    ]
    resources = ["${aws_cloudwatch_log_group.vpc_flowlogs.arn}:*"]
  }
}

resource "aws_iam_role_policy" "vpc_flowlogs_role_policy" {
  name   = "aisyah-vpc-flowlogs-policy"
  role   = aws_iam_role.vpc_flowlogs_role.id
  policy = data.aws_iam_policy_document.vpc_flowlogs_policy.json
}

# --- VPC Flow Log ---
resource "aws_flow_log" "vpc_flowlogs" {
  vpc_id               = aws_vpc.aisyah_tess_tf_vpc.id
  traffic_type         = "ALL"
  log_destination_type = "cloud-watch-logs"
  log_destination      = aws_cloudwatch_log_group.vpc_flowlogs.arn
  iam_role_arn         = aws_iam_role.vpc_flowlogs_role.arn
}
