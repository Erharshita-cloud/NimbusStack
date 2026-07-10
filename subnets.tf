resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.three_tier_vpc.id
  cidr_block              = var.public_subnet_1_cidr
  availability_zone       = var.az1
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet-1"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = aws_vpc.three_tier_vpc.id
  cidr_block              = var.public_subnet_2_cidr
  availability_zone       = var.az2
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet-2"
  }
}

resource "aws_subnet" "private_app_1" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = var.private_app_subnet_1_cidr
  availability_zone = var.az1

  tags = {
    Name = "Private-App-1"
  }
}

resource "aws_subnet" "private_app_2" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = var.private_app_subnet_2_cidr
  availability_zone = var.az2

  tags = {
    Name = "Private-App-2"
  }
}

resource "aws_subnet" "private_db_1" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = var.private_db_subnet_1_cidr
  availability_zone = var.az1

  tags = {
    Name = "Private-DB-1"
  }
}

resource "aws_subnet" "private_db_2" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = var.private_db_subnet_2_cidr
  availability_zone = var.az2

  tags = {
    Name = "Private-DB-2"
  }
}
