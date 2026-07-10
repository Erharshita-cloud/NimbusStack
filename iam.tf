############################################################
# Existing EC2 IAM Role
############################################################

resource "aws_iam_role" "three_tier_ec2_role" {
  name = "ThreeTier-EC2-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "ThreeTier-EC2-Role"
    Project     = var.project_name
    Environment = var.environment
  }
}

############################################################
# SSM Access for EC2 Instances
############################################################

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.three_tier_ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}