#!/bin/bash
EIP_ALLOC_ID="eipalloc-REPLACE_ME"

# Get IMDSv2 token and instance metadata
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 60")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
REGION=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/region)

# Reassociate the Elastic IP to this instance
/usr/local/bin/aws ec2 associate-address \
    --region "$REGION" \
    --instance-id "$INSTANCE_ID" \
    --allocation-id "$EIP_ALLOC_ID" \
    --allow-reassociation >> /var/log/keepalived-eip.log 2>&1
