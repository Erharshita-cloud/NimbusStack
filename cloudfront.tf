# -----------------------------------------
# CloudFront Distribution
# -----------------------------------------

resource "aws_cloudfront_distribution" "three_tier_cdn" {

  enabled = true

  comment = "${var.project_name}-${var.environment}-cloudfront"

  price_class = "PriceClass_100"


  # ALB as Origin
  origin {

    domain_name = aws_lb.three_tier_alb.dns_name

    origin_id = "alb-origin"


    custom_origin_config {

      http_port  = 80
      https_port = 443

      origin_protocol_policy = "http-only"

      origin_ssl_protocols = [
        "TLSv1.2"
      ]
    }
  }


  # Default Cache Behavior
  default_cache_behavior {

    target_origin_id = "alb-origin"


    viewer_protocol_policy = "redirect-to-https"


    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS",
      "POST",
      "PUT",
      "PATCH",
      "DELETE"
    ]


    cached_methods = [
      "GET",
      "HEAD"
    ]


    forwarded_values {

      query_string = true


      cookies {

        forward = "all"

      }
    }


    min_ttl     = 0
    default_ttl = 3600
    max_ttl     = 86400
  }


  # IPv6 Support
  is_ipv6_enabled = true


  # No custom domain currently
  restrictions {

    geo_restriction {

      restriction_type = "none"

    }
  }


  # HTTPS Certificate
  viewer_certificate {

    cloudfront_default_certificate = true

  }


  tags = {

    Name = "${var.project_name}-${var.environment}-cloudfront"

    Environment = var.environment

  }

}