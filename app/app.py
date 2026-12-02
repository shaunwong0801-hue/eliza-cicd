import base64
import os

import boto3

# Created once per Lambda container and reused across requests
s3 = boto3.client("s3")

BUCKET = os.environ["BUCKET"]
PHOTO_KEY = os.environ.get("PHOTO_KEY", "eliza.jpg")
ENV_NAME = os.environ.get("ENV_NAME", "dev")


def get_photo_tag():
    """Read the photo from S3 and embed it in the page as base64."""
    try:
        obj = s3.get_object(Bucket=BUCKET, Key=PHOTO_KEY)
        content_type = obj.get("ContentType", "image/jpeg")
        data = base64.b64encode(obj["Body"].read()).decode("utf-8")
        return f'<img src="data:{content_type};base64,{data}" alt="Eliza">'
    except Exception as err:  # photo missing or no access -> still show the page
        print(f"Could not load s3://{BUCKET}/{PHOTO_KEY}: {err}")
        return f"<p class='missing'>Photo not uploaded yet ({PHOTO_KEY})</p>"


def handler(event, context):
    html = f"""<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>For Eliza</title>
  <style>
    body {{ font-family: Georgia, serif; background: #fff5f7; color: #7a1f3d;
           text-align: center; padding: 40px 16px; }}
    h1 {{ font-size: 2.2rem; margin-bottom: 24px; }}
    img {{ max-width: 90%; max-height: 70vh; border-radius: 16px;
          box-shadow: 0 8px 24px rgba(0,0,0,.15); }}
    .env {{ margin-top: 24px; font: 12px monospace; color: #999; }}
    .missing {{ color: #999; }}
  </style>
</head>
<body>
  <h1>Hi my wife Eliza, I love you so fucking much</h1>
  {get_photo_tag()}
  <div class="env">environment: {ENV_NAME}</div>
</body>
</html>"""

    return {
        "statusCode": 200,
        "headers": {"Content-Type": "text/html; charset=utf-8"},
        "body": html,
    }
