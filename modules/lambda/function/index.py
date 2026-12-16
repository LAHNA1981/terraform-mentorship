import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def handler(event, context):
    logger.info(f"Received {len(event['Records'])} SQS messages")
    for record in event['Records']:
        body = json.loads(record['body'])
        logger.info(f"Message: {json.dumps(body)}")
    return {"statusCode": 200, "body": json.dumps({"processed": len(event['Records'])})}
