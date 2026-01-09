// Public Subnet A
#tfsec:ignore:aws-ec2-no-public-ip-subnet
resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.aisyah_tess_tf_vpc.id
  cidr_block              = var.public_subnet_cidr_a
  availability_zone       = var.availability_zone_a
  map_public_ip_on_launch = true

  tags = {
    Name = var.public_subnet_name_a
  }
}

// Public Subnet B
#tfsec:ignore:aws-ec2-no-public-ip-subnet
resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.aisyah_tess_tf_vpc.id
  cidr_block              = var.public_subnet_cidr_b
  availability_zone       = var.availability_zone_b
  map_public_ip_on_launch = true

  tags = {
    Name = var.public_subnet_name_b
  }
}

// Private App Subnet A
resource "aws_subnet" "private_app_a" {
  vpc_id            = aws_vpc.aisyah_tess_tf_vpc.id
  cidr_block        = var.private_app_subnet_cidr_a
  availability_zone = var.availability_zone_a

  tags = {
    Name = var.private_app_subnet_name_a
  }
}

// Private App Subnet B
resource "aws_subnet" "private_app_b" {
  vpc_id            = aws_vpc.aisyah_tess_tf_vpc.id
  cidr_block        = var.private_app_subnet_cidr_b
  availability_zone = var.availability_zone_b

  tags = {
    Name = var.private_app_subnet_name_b
  }
}

// Private DB Subnet A
resource "aws_subnet" "private_db_a" {
  vpc_id            = aws_vpc.aisyah_tess_tf_vpc.id
  cidr_block        = var.private_db_subnet_cidr_a
  availability_zone = var.availability_zone_a

  tags = {
    Name = var.private_db_subnet_name_a
  }
}

// Private DB Subnet B
resource "aws_subnet" "private_db_b" {
  vpc_id            = aws_vpc.aisyah_tess_tf_vpc.id
  cidr_block        = var.private_db_subnet_cidr_b
  availability_zone = var.availability_zone_b

  tags = {
    Name = var.private_db_subnet_name_b
  }
}
