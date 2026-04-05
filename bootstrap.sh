#!/usr/bin/env bash

set -e

BUCKET_NAME="projectmq-ecs-tf-state-2026"
REGION="eu-central-1"
DYNAMO_TABLE="terraform-locks"

echo "Creating S3 bucket..."

aws s3api create-bucket \
  --bucket "$BUCKET_NAME" \
  --region "$REGION" \
  --create-bucket-configuration LocationConstraint="$REGION" \
  || echo "Bucket may already exist"

echo "Enabling versioning..."

aws s3api put-bucket-versioning \
  --bucket "$BUCKET_NAME" \
  --versioning-configuration Status=Enabled
