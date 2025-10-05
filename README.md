# AWS Cost Optimization using Lambda, CloudWatch, and SNS

This project demonstrates how to automate AWS cost optimization by cleaning up **unused EBS snapshots** using a Lambda function. 
It also integrates **SNS for notifications** and **CloudWatch (EventBridge)** for scheduling.

## Features
- Lambda function to delete unused EBS snapshots
- SNS integration for email/SMS notifications
- CloudWatch scheduled rule to trigger Lambda daily
- IAM policy for required permissions

## Setup

### 1. Create SNS Topic
```bash
aws sns create-topic --name CostOptimizationAlerts
aws sns subscribe --topic-arn arn:aws:sns:<region>:<account_id>:CostOptimizationAlerts --protocol email --notification-endpoint <your_email>
```

### 2. Deploy Lambda
```bash
zip function.zip lambda/handler.py
aws lambda create-function   --function-name CostOptimizationLambda   --runtime python3.9   --role arn:aws:iam::<account_id>:role/<lambda_role>   --handler handler.lambda_handler   --zip-file fileb://function.zip   --environment Variables={SNS_TOPIC_ARN=arn:aws:sns:<region>:<account_id>:CostOptimizationAlerts}
```

### 3. Create CloudWatch Rule
```bash
aws events put-rule   --name DailySnapshotCleanup   --schedule-expression "rate(1 day)"

aws events put-targets   --rule DailySnapshotCleanup   --targets "Id"="1","Arn"="<lambda_arn>"
```

### 4. Update IAM Policy
Ensure Lambda execution role has permissions from `policies/lambda-iam-policy.json`.

---
## Repository Structure
- `lambda/handler.py` → Lambda function logic
- `policies/lambda-iam-policy.json` → IAM policy
- `cloudwatch-event.json` → Example CloudWatch schedule
- `deploy.sh` → Deployment helper script

---
## Author
Based on blog: [AWS Cost Optimization using Lambda Function](https://dev.to/abhishek_korde_31/aws-cost-optimization-using-lambda-function-20m1)
