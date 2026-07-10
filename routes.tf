#########################################################
# Public Route Table
#########################################################

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.three_tier_igw.id
  }

  tags = {
    Name = "Public-RT"
  }
}

resource "aws_route_table_association" "public_subnet1_assoc" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet2_assoc" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

#########################################################
# Private App Route Table 1
#########################################################

resource "aws_route_table" "private_app_rt_1" {
  vpc_id = aws_vpc.three_tier_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_1.id
  }

  tags = {
    Name = "Private-App-RT-A"
  }
}

resource "aws_route_table_association" "private_app1_assoc" {
  subnet_id      = aws_subnet.private_app_1.id
  route_table_id = aws_route_table.private_app_rt_1.id
}

#########################################################
# Private App Route Table 2
#########################################################

resource "aws_route_table" "private_app_rt_2" {
  vpc_id = aws_vpc.three_tier_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_2.id
  }

  tags = {
    Name = "Private-App-RT-B"
  }
}

resource "aws_route_table_association" "private_app2_assoc" {
  subnet_id      = aws_subnet.private_app_2.id
  route_table_id = aws_route_table.private_app_rt_2.id
}

#########################################################
# Private DB Route Table 1
#########################################################

resource "aws_route_table" "private_db_rt_1" {
  vpc_id = aws_vpc.three_tier_vpc.id

  tags = {
    Name = "Private-DB-RT"
  }
}

resource "aws_route_table_association" "private_db1_assoc" {
  subnet_id      = aws_subnet.private_db_1.id
  route_table_id = aws_route_table.private_db_rt_1.id
}

resource "aws_route_table_association" "private_db2_assoc" {
  subnet_id      = aws_subnet.private_db_2.id
  route_table_id = aws_route_table.private_db_rt.id
}
