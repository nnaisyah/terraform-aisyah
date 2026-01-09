# ===============================
# NAT Gateway with Existing EIP
# ===============================

# Import your existing EIP first (run in CLI)
# terraform import aws_eip.nat eipalloc-0ab7df5e194db6a8d

resource "aws_eip" "nat" {
  vpc = true

  tags = {
    Name = "aisyah-tess-tf-nat-eip"
  }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_a.id

  tags = {
    Name = "aisyah-tess-tf-nat"
  }
}

# ===============================
# Private Route Table
# ===============================
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.aisyah_tess_tf_vpc.id

  tags = {
    Name = "aisyah-tess-tf-private-rt"
  }
}

# Route all traffic from private subnets to NAT Gateway
resource "aws_route" "private_nat" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat.id
}

# ===============================
# Associate private subnets with private route table
# ===============================
resource "aws_route_table_association" "private_app_a" {
  subnet_id      = aws_subnet.private_app_a.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_app_b" {
  subnet_id      = aws_subnet.private_app_b.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_db_a" {
  subnet_id      = aws_subnet.private_db_a.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_db_b" {
  subnet_id      = aws_subnet.private_db_b.id
  route_table_id = aws_route_table.private.id
}

