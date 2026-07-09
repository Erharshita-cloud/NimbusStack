############################################################
# Get Current AWS Account ID
############################################################

data "aws_caller_identity" "current" {}

############################################################
# SNS Topic
############################################################

resource "aws_sns_topic" "alerts" {
  name = "three-tier-alerts"

  tags = {
    Name = "three-tier-alerts"
  }
}

############################################################
# Email Subscription
############################################################

resource "aws_sns_topic_subscription" "email_subscription" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

############################################################
# SNS Topic Policy
############################################################

data "aws_iam_policy_document" "sns_topic_policy" {

  statement {
    sid    = "AllowCloudWatchToPublish"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudwatch.amazonaws.com"]
    }

    actions = [
      "SNS:Publish"
    ]

    resources = [
      aws_sns_topic.alerts.arn
    ]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"
      values   = [data.aws_caller_identity.current.account_id]
    }
  }
}

############################################################
# Attach Policy to SNS Topic
############################################################

resource "aws_sns_topic_policy" "alerts_policy" {
  arn    = aws_sns_topic.alerts.arn
  policy = data.aws_iam_policy_document.sns_topic_policy.json
}