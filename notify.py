import json
import boto3
import os

sns = boto3.client("sns")

SNS_TOPIC_ARN = os.environ["SNS_TOPIC_ARN"]

def lambda_handler(event, context):
    source = event.get("source", "unknown")
    detail_type = event.get("detail-type", "unknown")
    detail = event.get("detail", {})

    subject = f"AWS Event Triggered: {detail_type}"

    message = f"""
Event Source: {source}
Event Type: {detail_type}

Event Detail:
{json.dumps(detail, indent=2)}
"""

    response = sns.publish(
        TopicArn=SNS_TOPIC_ARN,
        Subject=subject,
        Message=message
    )

    return {
        "statusCode": 200,
        "messageId": response["MessageId"]
    }
