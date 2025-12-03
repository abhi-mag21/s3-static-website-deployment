#!/bin/bash

# Deploy website files to S3 bucket
# Bucket: abhimag-staticweb-1

BUCKET_NAME="abhimag-staticweb-1"
WEBSITE_DIR="./website-files"

echo "Deploying website files to S3 bucket: $BUCKET_NAME"

# Check if website files directory exists
if [ ! -d "$WEBSITE_DIR" ]; then
    echo "❌ Website files directory not found: $WEBSITE_DIR"
    exit 1
fi

# Upload all files from website-files directory
aws s3 sync $WEBSITE_DIR s3://$BUCKET_NAME --delete

if [ $? -eq 0 ]; then
    echo "✅ Website files uploaded successfully"
    echo ""
    echo "🌐 Your website is live at:"
    echo "http://$BUCKET_NAME.s3-website.eu-north-1.amazonaws.com"
else
    echo "❌ Failed to upload website files"
    exit 1
fi
