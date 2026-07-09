############################################################
# Auto Scaling Group
############################################################

resource "aws_autoscaling_group" "three_tier_asg" {

  name = "ThreeTier-ASG"

  min_size         = 1
  desired_capacity = 1
  max_size         = 2

  health_check_type         = "ELB"
  health_check_grace_period = 300

  vpc_zone_identifier = [
    aws_subnet.private_app_1.id,
    aws_subnet.private_app_2.id
  ]

  launch_template {
    id      = aws_launch_template.three_tier_lt.id
    version = "$Latest"
  }

  target_group_arns = [
    aws_lb_target_group.three_tier_tg.arn
  ]

  tag {
    key                 = "Name"
    value               = "ThreeTier-App"
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = "Production"
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = "AWS-ThreeTier"
    propagate_at_launch = true
  }

  tag {
    key                 = "ManagedBy"
    value               = "Terraform"
    propagate_at_launch = true
  }

  lifecycle {
    create_before_destroy = true
  }
}

############################################################
# Target Tracking Scaling Policy
############################################################

resource "aws_autoscaling_policy" "cpu_target_tracking" {

  name                   = "ThreeTier-CPU-Scaling"
  autoscaling_group_name = aws_autoscaling_group.three_tier_asg.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {

    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 70.0
  }

  estimated_instance_warmup = 300
}