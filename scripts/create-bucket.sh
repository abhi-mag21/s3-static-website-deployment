#!/bin/bash

# S3 Static Website Deployment Script
# Bucket: abhimag-staticweb-1
# Region: eu-north-1

BUCKET_NAME="abhimag-staticweb-1"
REGION="eu-north-1"

echo "Creating S3 bucket: $BUCKET_NAME in region: $REGION"

# Step 1: Create S3 bucket
aws s3api create-bucket \
    --bucket $BUCKET_NAME \
    --region $REGION \
    --create-bucket-configuration LocationConstraint=$REGION

if [ $? -eq 0 ]; then
    echo "✅ Bucket created successfully"
else
    echo "❌ Failed to create bucket"
    exit 1
fi

# Step 2: Enable static website hosting
echo "Enabling static website hosting..."
aws s3 website s3://$BUCKET_NAME \
    --index-document index.html \
    --error-document error.html

if [ $? -eq 0 ]; then
    echo "✅ Static website hosting enabled"
else
    echo "❌ Failed to enable static website hosting"
    exit 1
fi

# Step 3: Apply bucket policy
echo "Applying public read bucket policy..."
aws s3api put-bucket-policy \
    --bucket $BUCKET_NAME \
    --policy file://bucket-policy.json

if [ $? -eq 0 ]; then
    echo "✅ Bucket policy applied successfully"
else
    echo "❌ Failed to apply bucket policy"
    exit 1
fi

echo ""
echo "🎉 S3 bucket setup completed!"
echo "Website URL: http://$BUCKET_NAME.s3-website.$REGION.amazonaws.com"
