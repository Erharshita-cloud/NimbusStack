############################################################
# ALB 5XX Error Alarm
############################################################

resource "aws_cloudwatch_metric_alarm" "alb_5xx_errors" {
  alarm_name          = "ALB-5XX-Errors"
  alarm_description   = "Alarm when the ALB returns more than 5 HTTP 5XX errors."

  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_ELB_5XX_Count"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  threshold           = 5
  comparison_operator = "GreaterThanThreshold"

  dimensions = {
    LoadBalancer = aws_lb.three_tier_alb.arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  insufficient_data_actions = []

  tags = {
    Name = "ALB-5XX-Errors"
  }
}

############################################################
# ALB Unhealthy Targets Alarm
############################################################

resource "aws_cloudwatch_metric_alarm" "alb_unhealthy_targets" {
  alarm_name          = "ALB-Unhealthy-Targets"
  alarm_description   = "Alarm when one or more targets become unhealthy."

  namespace           = "AWS/ApplicationELB"
  metric_name         = "UnHealthyHostCount"
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 1
  threshold           = 0
  comparison_operator = "GreaterThanThreshold"

  dimensions = {
    TargetGroup  = aws_lb_target_group.three_tier_tg.arn_suffix
    LoadBalancer = aws_lb.three_tier_alb.arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  insufficient_data_actions = []

  tags = {
    Name = "ALB-Unhealthy-Targets"
  }
}

############################################################
# ALB Healthy Host Count Alarm
############################################################

resource "aws_cloudwatch_metric_alarm" "alb_healthy_hosts" {
  alarm_name          = "ALB-HealthyHostCount-Alarm"
  alarm_description   = "Alarm when there are no healthy targets."

  namespace           = "AWS/ApplicationELB"
  metric_name         = "HealthyHostCount"
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 1
  threshold           = 1
  comparison_operator = "LessThanThreshold"

  dimensions = {
    TargetGroup  = aws_lb_target_group.three_tier_tg.arn_suffix
    LoadBalancer = aws_lb.three_tier_alb.arn_suffix
  }

  alarm_actions = [
    aws_sns_topic.alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.alerts.arn
  ]

  insufficient_data_actions = []

  tags = {
    Name = "ALB-HealthyHostCount-Alarm"
  }
}