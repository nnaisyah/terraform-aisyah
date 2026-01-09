# App Server EC2 Instance
resource "aws_instance" "app" {
  ami                    = var.ami_id_app
  instance_type          = var.instance_type_app
  subnet_id              = var.subnet_id_app
  vpc_security_group_ids = [var.app_sg_id]
  key_name               = var.key_pair_name
  iam_instance_profile   = var.iam_instance_profile

  user_data = <<-EOF
  <powershell>
  Install-WindowsFeature -Name Web-Server -IncludeManagementTools
  New-NetFirewallRule -DisplayName "Allow HTTP 80" -Direction Inbound -Protocol TCP -LocalPort 80 -Action Allow
  Set-Content -Path "C:\\inetpub\\wwwroot\\index.html" -Value "OK"
  Start-Service W3SVC
  </powershell>
  EOF

  # IMDSv2 (fix tfsec: enforce-http-token-imds)
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # EBS encryption (fix tfsec: enable-at-rest-encryption)
  root_block_device {
    encrypted = true
  }

  tags = { Name = "aisyah-tess-tf-app-server" }
}

resource "aws_instance" "db" {
  ami                    = var.ami_id_db
  instance_type          = var.instance_type_db
  subnet_id              = var.subnet_id_db
  vpc_security_group_ids = [var.db_sg_id]
  key_name               = var.key_pair_name
  iam_instance_profile   = var.iam_instance_profile

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    encrypted = true
  }

  tags = { Name = "aisyah-tess-tf-db-server" }
}

resource "aws_instance" "bastion" {
  ami                    = var.ami_id_bastion
  instance_type          = var.instance_type_bastion
  subnet_id              = var.subnet_id_bastion
  vpc_security_group_ids = [var.bastion_sg_id]
  key_name               = var.key_pair_name_bastion
  iam_instance_profile   = var.iam_instance_profile

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    encrypted = true
  }

  tags = { Name = "aisyah-tess-tf-bastion" }
}
