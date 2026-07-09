############################################################
# Application Load Balancer
############################################################

resource "aws_lb" "three_tier_alb" {
  name               = "ThreeTier-ALB"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb_sg.id
  ]

  subnets = [
    aws_subnet.public_subnet_1.id,
    aws_subnet.public_subnet_2.id
  ]

  enable_deletion_protection = false

  tags = {
    Name = "ThreeTier-ALB"
  }
}

############################################################
# Target Group
############################################################

resource "aws_lb_target_group" "three_tier_tg" {
  name        = "ThreeTier-TG"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"

  vpc_id = aws_vpc.three_tier_vpc.id

  health_check {
    enabled             = true
    path                = "/health.php"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    port                = "traffic-port"
  }

  tags = {
    Name = "ThreeTier-TG"
  }
}

############################################################
# HTTP Listener
############################################################

resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.three_tier_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "forward"

    target_group_arn = aws_lb_target_group.three_tier_tg.arn
  }
}

############################################################
# Optional HTTPS Listener
# Uncomment after creating ACM certificate
############################################################

# resource "aws_lb_listener" "https_listener" {
#   load_balancer_arn = aws_lb.three_tier_alb.arn
#   port              = 443
#   protocol          = "HTTPS"
#   ssl_policy         = "ELBSecurityPolicy-2016-08"
#   certificate_arn   = aws_acm_certificate.ssl_cert.arn
#
#   default_action {
#     type             = "forward"
#     target_group_arn = aws_lb_target_group.three_tier_tg.arn
#   }
# }