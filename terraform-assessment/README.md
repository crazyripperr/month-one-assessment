# TechCorp AWS Infrastructure

This Terraform project deploys a highly available 3-tier web application on AWS with VPC, load balancer, web servers, and database.

---

## Prerequisites

1. **AWS Account** with active payment method
2. **Terraform** installed (v1.0+)
   ```bash
   terraform --version
   ```
3. **AWS CLI** configured
   ```bash
   aws configure
   ```
4. **SSH Key Pair** created in AWS EC2
5. **Your Public IP Address**
   ```bash
   curl ifconfig.me
   ```

---

## Project Structure

```
terraform-assessment/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── terraform.tfvars.example
├── user_data/
│   ├── web_server_setup.sh
│   └── db_server_setup.sh
├── evidence/
└── README.md
```

---

## Configuration

### 1. Clone Repository

```bash
git clone https://github.com/yourusername/month-one-assessment.git
cd month-one-assessment
```

### 2. Create terraform.tfvars

```bash
cp terraform.tfvars.example terraform.tfvars
nano terraform.tfvars
```

**Add your values:**

```hcl
aws_region            = "us-east-1"
instance_type_web     = "t3.micro"
instance_type_db      = "t3.small"
instance_type_bastion = "t3.micro"
key_name              = "your-key-pair-name"
my_ip                 = "YOUR.IP.ADDRESS/32"
```

---

## Deployment

### Step 1: Initialize

```bash
terraform init
```

### Step 2: Validate

```bash
terraform validate
```

### Step 3: Plan

```bash
terraform plan
```

### Step 4: Deploy

```bash
terraform apply
```

Type `yes` when prompted.

**Deployment time:** 5-10 minutes

---

## Accessing Resources

### View Outputs

```bash
terraform output
```

### Access Web Application

```bash
# Get load balancer URL
terraform output load_balancer_dns

# Open in browser
http://<LOAD_BALANCER_DNS>
```

### SSH to Bastion

```bash
ssh -i ~/.ssh/your-key.pem ec2-user@<BASTION_PUBLIC_IP>
```

### SSH to Web Servers (from bastion)

```bash
ssh ec2-user@<WEB_SERVER_PRIVATE_IP>
# Password: TechCorp2024!
```

### SSH to Database (from bastion)

```bash
ssh ec2-user@<DATABASE_PRIVATE_IP>
# Password: TechCorp2024!

# Connect to PostgreSQL
sudo -u postgres psql
\l
\c techcorp_db
\q
```

---

## Cleanup / Destroy

### Destroy All Resources

```bash
terraform destroy
```

Type `yes` when prompted.

**This will delete ALL resources and cannot be undone.**

### Verify Cleanup

```bash
aws ec2 describe-instances --region us-east-1 \
  --filters "Name=tag:project,Values=alt-assignment"
```

---

## Resources Created

- 1 VPC (10.0.0.0/16)
- 4 Subnets (2 public, 2 private)
- 1 Internet Gateway
- 2 NAT Gateways
- 3 Security Groups
- 4 EC2 Instances (1 bastion, 2 web, 1 database)
- 1 Application Load Balancer
- 1 Target Group

**Total:** ~35 resources

---

## Troubleshooting

### Cannot SSH to Bastion

```bash
# Check your IP
curl ifconfig.me

# Update terraform.tfvars with new IP
my_ip = "NEW.IP/32"

# Apply changes
terraform apply
```

### Load Balancer Not Responding

Wait 2-3 minutes for health checks to pass.

Check target health:
```bash
aws elbv2 describe-target-health \
  --target-group-arn <TARGET_GROUP_ARN>
```

### Terraform State Issues

```bash
# Refresh state
terraform refresh

# Re-run plan
terraform plan
```

---

## Cost Estimate

**Approximate monthly cost (us-east-1):**
- EC2 Instances: ~$40
- NAT Gateways: ~$65
- Load Balancer: ~$23
- **Total: ~$130/month**

**To avoid charges:** Run `terraform destroy` when done.

---

## Security Notes

- Never commit `terraform.tfvars` to Git
- Keep `.pem` files secure
- Rotate passwords from user data scripts
- Use IAM roles in production

---

## Author

[Your Name]

## License

Educational Project - TechCorp Assessment