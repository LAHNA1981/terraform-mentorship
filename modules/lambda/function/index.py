import json
import logging
import boto3
import os

logger = logging.getLogger()
logger.setLevel(logging.INFO)

ses = boto3.client("ses")
FROM_EMAIL = os.environ.get("SES_FROM_EMAIL", "noreply@tamda.cloud")

def handler(event, context):
    logger.info(f"Received {len(event['Records'])} SQS messages")
    for record in event['Records']:
        try:
            body = json.loads(record['body'])
            event_type = body.get("event", "Unknown")
            logger.info(f"Event: {event_type} — {json.dumps(body)}")

            if event_type == "LowStock":
                send_low_stock_email(body)
        except json.JSONDecodeError as e:
            logger.error(f"Invalid JSON: {record['body'][:200]} — {e}")
    return {"statusCode": 200, "body": json.dumps({"processed": len(event['Records'])})}

def send_low_stock_email(body):
    tenant_id = body.get("tenant_id", "unknown")
    product_name = body.get("product_name", "Unknown Product")
    current_stock = body.get("current_stock", 0)
    threshold = body.get("threshold", 5)

    # For now, hardcode the recipient — in production, look up the tenant's admin email
    recipient = os.environ.get("ALERT_EMAIL", "oulaid1111@gmail.com")

    subject = f"Low Stock Alert: {product_name} (only {current_stock} left)"
    html_body = f"""
    <html>
    <body>
        <h2>Low Stock Alert</h2>
        <p>Product: <strong>{product_name}</strong></p>
        <p>Current stock: <strong>{current_stock}</strong></p>
        <p>Threshold: {threshold}</p>
        <p>Tenant: {tenant_id}</p>
        <p>Please restock soon.</p>
    </body>
    </html>
    """

    try:
        ses.send_email(
            Source=FROM_EMAIL,
            Destination={"ToAddresses": [recipient]},
            Message={
                "Subject": {"Data": subject},
                "Body": {"Html": {"Data": html_body}},
            },
        )
        logger.info(f"Low stock email sent to {recipient}")
    except Exception as e:
        logger.error(f"Failed to send email: {e}")
