resource "aws_launch_template" "three_tier_lt" {

  name = "ThreeTier-LT"
  image_id      = var.ami_id
  instance_type = var.instance_type

  vpc_security_group_ids = [
    aws_security_group.app_sg.id
  ]

  iam_instance_profile {
    name = "ThreeTier-EC2-Role"
  }

  monitoring {
    enabled = true
  }

  credit_specification {
    cpu_credits = "standard"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    instance_metadata_tags      = "enabled"
  }

 block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 20
      volume_type           = "gp3"
      iops                  = 3000
      throughput            = 125
      encrypted             = true
      delete_on_termination = true
    }
  }

  user_data = base64encode(
    file("${path.module}/user-data.sh")
  )

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name        = "ThreeTier-App"
      Environment = "Production"
      Project     = "AWS-ThreeTier"
      ManagedBy   = "AutoScaling"
    }
  }

  tags = {
    Name = "ThreeTier-LT"
  }
}