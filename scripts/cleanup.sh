#!/bin/bash

# Cleanup script to delete S3 bucket and all contents
# Bucket: abhimag-staticweb-1

BUCKET_NAME="abhimag-staticweb-1"
REGION="eu-north-1"

echo "⚠️  WARNING: This will delete the entire S3 bucket and all its contents!"
echo "Bucket: $BUCKET_NAME"
echo ""
read -p "Are you sure you want to continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Operation cancelled."
    exit 0
fi

echo "Deleting all objects from bucket..."
aws s3 rm s3://$BUCKET_NAME --recursive

if [ $? -eq 0 ]; then
    echo "✅ All objects deleted"
else
    echo "❌ Failed to delete objects"
    exit 1
fi

echo "Deleting bucket..."
aws s3api delete-bucket --bucket $BUCKET_NAME --region $REGION

if [ $? -eq 0 ]; then
    echo "✅ Bucket deleted successfully"
    echo "🧹 Cleanup completed!"
else
    echo "❌ Failed to delete bucket"
    exit 1
fi
