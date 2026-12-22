import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def handler(event, context):
    logger.info(f"Received {len(event['Records'])} SQS messages")
    for record in event['Records']:
        try:
            # Strip BOM if present
            body_str = record['body'].lstrip('\ufeff')
            body = json.loads(body_str)
            logger.info(f"Message: {json.dumps(body)}")
        except json.JSONDecodeError as e:
            logger.error(f"Invalid JSON: {record['body'][:200]}")
            logger.error(f"Error: {e}")
    return {"statusCode": 200, "body": json.dumps({"processed": len(event['Records'])})}
