############################################################
# ALB Security Group
############################################################

resource "aws_security_group" "alb_sg" {
  name        = "ALB-SG"
  description = "Allowing HTTP and HTTPS"
  vpc_id      = aws_vpc.three_tier_vpc.id

  ingress {
    description = "Allow HTTP from Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS from Internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow HTTP to App Instances"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  tags = {
    Name = "ALB-SG"
  }
}

############################################################
# Application Security Group
############################################################

resource "aws_security_group" "app_sg" {
  name        = "APP-SG"
  description = "Security Group for EC2 Application Server"
  vpc_id      = aws_vpc.three_tier_vpc.id

  ingress {
    description     = "Allow traffic only from the ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  # Optional if using SSM only:
  # Remove SSH rule completely

  egress {
    description = "Allow outbound access (internet via NAT, RDS, AWS services)"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "APP-SG"
  }
}

############################################################
# Database Security Group
############################################################

resource "aws_security_group" "db_sg" {
  name        = "DB-SG"
  description = "Security Group for RDS"
  vpc_id      = aws_vpc.three_tier_vpc.id

  ingress {
    description     = "Allow MySQL from App Servers"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  egress {
    description = "Allow return traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "DB-SG"
  }
}