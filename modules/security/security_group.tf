# =========================
# App Server SG
# =========================
#tfsec:ignore:aws-ec2-no-public-egress-sgr
resource "aws_security_group" "app_sg" {
  name        = "aisyah-tess-app-sg"
  description = "Allow HTTP/HTTPS from ALB and RDP from Bastion"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Allow HTTP from ALB / Health checks"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  ingress {
    description     = "Allow HTTPS from ALB"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  ingress {
    description     = "Allow RDP from Bastion Host"
    from_port       = 3389
    to_port         = 3389
    protocol        = "tcp"
    security_groups = [aws_security_group.bastion_sg.id]
  }

  # App -> DB only
  egress {
    description     = "Allow DB traffic only to DB servers"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.db_sg.id]
  }

  # Needed for Windows update / SSM
  egress {
    description = "Allow HTTPS outbound (Windows update/SSM)"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "aisyah-tess-tf-app-sg" }
}

# =========================
# Database Server SG
# =========================
#tfsec:ignore:aws-ec2-no-public-egress-sgr
resource "aws_security_group" "db_sg" {
  name        = "aisyah-tess-db-sg"
  description = "Allow DB traffic from App Server only"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Allow DB access only from app servers"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  ingress {
    description     = "SSH access if DB is EC2 Linux type"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  # Needed for patching/SSM
  egress {
    description = "Allow HTTPS outbound (patching/SSM)"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "aisyah-tess-tf-db-sg" }
}

# =========================
# Bastion Host SG
# =========================
#tfsec:ignore:aws-ec2-no-public-egress-sgr
resource "aws_security_group" "bastion_sg" {
  name        = "aisyah-tess-bastion-sg"
  description = "Allow RDP access from admin IP"
  vpc_id      = var.vpc_id

  ingress {
    description = "RDP from admin IP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["34.103.10.144/32"]
  }

  # Bastion -> App RDP only
  egress {
    description     = "Allow RDP only to App servers"
    from_port       = 3389
    to_port         = 3389
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  # Needed for Windows update / SSM
  egress {
    description = "Allow HTTPS outbound (Windows update/SSM)"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "aisyah-tess-tf-bastion-sg" }
}

# =========================
# ALB SG
# =========================
# ALB must be public (intentional)
#tfsec:ignore:aws-ec2-no-public-ingress-sgr
resource "aws_security_group" "alb_sg" {
  name        = "aisyah-tess-alb-sg"
  description = "Allow HTTP/HTTPS from public internet"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS from anywhere"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # ALB -> App only
  egress {
    description     = "Allow HTTP only to App servers"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  tags = { Name = "aisyah-tess-tf-alb-sg" }
}
