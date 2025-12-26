resource "aws_sns_topic" "snsnotification" {
    name = "sns email notifications"
  
}

resource "aws_sns_topic_subscription" "sns-email" {
topic_arn = aws_sns_topic.snsnotification.arn
protocol = "email"
endpoint = var.notification_email
  
}