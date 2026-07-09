#############################################
# Elastic IP for NAT Gateway 1
#############################################

resource "aws_eip" "nat_eip_1" {
  domain = "vpc"

  tags = {
    Name = "ThreeTier-NAT-1-EIP"
  }
}

#############################################
# NAT Gateway 1
#############################################

resource "aws_nat_gateway" "nat_1" {
  allocation_id = aws_eip.nat_eip_1.id
  subnet_id     = aws_subnet.public_subnet_1.id


  depends_on = [
    aws_internet_gateway.three_tier_igw
  ]
  
  tags = {
    Name = "ThreeTier-NAT-1"
  }
}

#############################################
# Elastic IP for NAT Gateway 2
#############################################

resource "aws_eip" "nat_eip_2" {
  domain = "vpc"

  tags = {
    Name = "ThreeTier-NAT-2-EIP"
  }
}

#############################################
# NAT Gateway 2
#############################################

resource "aws_nat_gateway" "nat_2" {
  allocation_id = aws_eip.nat_eip_2.id
  subnet_id     = aws_subnet.public_subnet_2.id
 

  depends_on = [
    aws_internet_gateway.three_tier_igw
  ]

  tags = {
    Name = "ThreeTier-NAT-2"
  }

  
}