# S3 Static Website Deployment

This repository contains the complete guide and files for deploying a static website on Amazon S3.

**Live Website:** http://abhimag-staticweb-1.s3-website.eu-north-1.amazonaws.com  
**S3 Bucket Name:** abhimag-staticweb-1  
**Region:** eu-north-1

## Prerequisites

- AWS Account with free tier access
- AWS CLI installed and configured
- Basic HTML, CSS, JS files

## Step-by-Step Deployment Guide

### Step 1: Create S3 Bucket

```bash
aws s3api create-bucket \
    --bucket abhimag-staticweb-1 \
    --region eu-north-1 \
    --create-bucket-configuration LocationConstraint=eu-north-1
```

### Step 2: Enable Static Website Hosting

```bash
aws s3 website s3://abhimag-staticweb-1 \
    --index-document index.html \
    --error-document error.html
```

### Step 3: Create Bucket Policy for Public Access

Create a file named `bucket-policy.json`:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::abhimag-staticweb-1/*"
    }
  ]
}
```

Apply the policy:

```bash
aws s3api put-bucket-policy \
    --bucket abhimag-staticweb-1 \
    --policy file://bucket-policy.json
```

### Step 4: Upload Website Files

Upload all your website files:

```bash
aws s3 sync ./website-files s3://abhimag-staticweb-1
```

Or upload individual files:

```bash
aws s3 cp index.html s3://abhimag-staticweb-1/
aws s3 cp style.css s3://abhimag-staticweb-1/
aws s3 cp script.js s3://abhimag-staticweb-1/
```

### Step 5: Verify Deployment

Your website will be accessible at:
http://abhimag-staticweb-1.s3-website.eu-north-1.amazonaws.com

## File Structure

```
s3-static-website-deployment/
├── README.md
├── bucket-policy.json
├── website-files/
│   ├── index.html
│   ├── style.css
│   └── script.js
└── scripts/
    ├── create-bucket.sh
    ├── deploy-website.sh
    └── cleanup.sh
```

## Cleanup

To delete the bucket and all contents:

```bash
aws s3 rm s3://abhimag-staticweb-1 --recursive
aws s3api delete-bucket --bucket abhimag-staticweb-1 --region eu-north-1
```

## Cost Considerations

- S3 storage: ~$0.023 per GB/month
- Data transfer: First 1 GB free per month
- Requests: GET requests ~$0.0004 per 1,000 requests

## Troubleshooting

1. **403 Forbidden Error**: Check bucket policy is applied correctly
2. **404 Not Found**: Ensure index.html exists in bucket root
3. **Access Denied**: Verify IAM permissions for S3 operations

---

**Author:** abhi-mag21  
**Project:** S3 Static Website Deployment Guide
