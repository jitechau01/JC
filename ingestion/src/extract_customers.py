"""Upload the sample customer file to S3 (landing zone for Snowpipe)."""
import os
import boto3

bucket = os.environ["S3_BUCKET"]
boto3.client("s3").upload_file("data/sample/customer.csv", bucket, "telco/customer/customer.csv")
print(f"Uploaded customer.csv to s3://{bucket}/telco/customer/")
