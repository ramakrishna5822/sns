data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda"
  output_path = "${path.module}/lambda.zip"
}

resource "aws_lambda_function" "notify" {
  function_name = "eventbridge-sns-notifier"
  role          = aws_iam_role.lambda_role.arn
  handler       = "notify.lambda_handler"
  runtime       = "python3.10"
  timeout       = 30

  filename         = data.archive_file.lambda_zip.output_path
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  environment {
    variables = {
      SNS_TOPIC_ARN = aws_sns_topic.snsnotification.arn
    }
  }
}
