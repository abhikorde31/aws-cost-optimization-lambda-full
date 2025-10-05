#!/bin/bash
set -e

FUNCTION_NAME="CostOptimizationLambda"
ROLE_ARN="arn:aws:iam::<account_id>:role/<lambda_role>"
SNS_TOPIC_ARN="arn:aws:sns:<region>:<account_id>:CostOptimizationAlerts"

# Package Lambda
zip -j function.zip lambda/handler.py

# Deploy Lambda
aws lambda create-function   --function-name $FUNCTION_NAME   --runtime python3.9   --role $ROLE_ARN   --handler handler.lambda_handler   --zip-file fileb://function.zip   --environment Variables={SNS_TOPIC_ARN=$SNS_TOPIC_ARN}
