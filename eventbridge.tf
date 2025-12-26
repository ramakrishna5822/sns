resource "aws_cloudwatch_event_rule" "rules" {
  for_each = {
    for rule in var.event_rules : rule.name => rule
  }

  name = each.value.name

  event_pattern = jsonencode({
    source      = each.value.source
    detail-type = each.value.detail_type
  })
}

resource "aws_cloudwatch_event_target" "lambda_target" {
  for_each = aws_cloudwatch_event_rule.rules

  rule      = each.value.name
  target_id = "lambda"
  arn       = aws_lambda_function.notify.arn
}

resource "aws_lambda_permission" "allow_eventbridge" {
  for_each = aws_cloudwatch_event_rule.rules

  statement_id  = "AllowExecutionFromEventBridge-${each.key}"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.notify.function_name
  principal     = "events.amazonaws.com"
  source_arn    = each.value.arn
}
