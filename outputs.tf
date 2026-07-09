############################################################
# VPC
############################################################

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.three_tier_vpc.id
}

############################################################
# Application Load Balancer
############################################################

output "alb_dns_name" {
  description = "ALB DNS Name"
  value       = aws_lb.three_tier_alb.dns_name
}

############################################################
# CloudFront
############################################################

output "cloudfront_domain_name" {
  description = "CloudFront Domain Name"
  value       = aws_cloudfront_distribution.three_tier_cdn.domain_name
}

############################################################
# Auto Scaling Group
############################################################

output "autoscaling_group_name" {
  description = "Auto Scaling Group Name"
  value       = aws_autoscaling_group.three_tier_asg.name
}

############################################################
# RDS
############################################################

output "rds_endpoint" {
  description = "RDS Endpoint"
  value       = aws_db_instance.three_tier_rds.endpoint
}

############################################################
# SNS
############################################################

output "sns_topic_arn" {
  description = "SNS Topic ARN"
  value       = aws_sns_topic.alerts.arn
}