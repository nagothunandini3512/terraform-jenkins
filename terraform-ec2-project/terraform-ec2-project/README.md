# Multi-environment AWS EC2 Terraform project

Creates one Amazon Linux 2023 EC2 instance and one security group per environment, using an existing VPC and subnet. The latest x86_64 Amazon Linux 2023 AMI is resolved via AWS Systems Manager public parameters. A newer AMI may cause replacement on a subsequent plan; pin an approved AMI for controlled production releases.

| Environment | Instance | EBS root disk |
|---|---|---|
| dev | t3.micro | 10 GiB |
| staging | t3.small | 20 GiB |
| prod | t3.medium | 30 GiB |

Default region: ap-south-1 (Mumbai). All instances have encrypted gp3 disks, IMDSv2 required, no public IP, and no inbound security group rules. No SSH key or SSM instance role is configured. Add approved private access or an SSM role and connectivity if you need interactive access. Outbound internet access depends on existing subnet routing. Production is a single instance, not HA.

## Prerequisites
- Terraform >= 1.5, AWS credentials with appropriate EC2, SSM parameter read and related permissions.
- Existing VPC and subnet in each selected region. Replace the placeholder IDs in each environment's terraform.tfvars. Choose private subnets for the intended isolation.
- Use IAM role or short-lived AWS credentials (not root credentials). For Jenkins, bind credentials using its AWS credentials plugin or use an agent IAM role.

Find IDs using the AWS console or AWS CLI:

```bash
aws ec2 describe-vpcs --region ap-south-1 --query 'Vpcs[].VpcId'
aws ec2 describe-subnets --region ap-south-1 --query 'Subnets[].[SubnetId,VpcId,AvailabilityZone]' --output table
```

## Run from repository root

```bash
terraform -chdir=terraform/dev init
terraform -chdir=terraform/dev validate
terraform -chdir=terraform/dev plan -var-file=terraform.tfvars -out=tfplan
terraform -chdir=terraform/dev apply -input=false tfplan
terraform -chdir=terraform/dev output
```

For staging or prod, replace `dev` in every command with `staging` or `prod`. Review each plan before applying. `terraform.tfvars` is automatically loaded; explicit `-var-file` is shown for CI/CD integration. Paths are relative to the selected working directory. Apply the saved plan from the same environment and workspace; no variable file is needed on saved-plan apply.

## CI/CD configuration

| Input | dev example |
|---|---|
| Working directory | terraform/dev |
| Variable file | terraform.tfvars |
| Init arguments | none |
| Plan arguments | -input=false -var-file=terraform.tfvars -out=tfplan |
| Apply arguments | -input=false tfplan |

Use the corresponding directory for each environment. Preserve the saved plan securely between plan and apply stages and require approval for production. Use the same Terraform version and provider lock file. Do not commit credentials, plans or state; commit generated `.terraform.lock.hcl` files.

## State management

Each root directory uses its own local state file (`terraform/<environment>/terraform.tfstate`). This is suitable for local testing, not ephemeral or distributed Jenkins agents. Before using shared CI/CD, configure a remote backend such as S3 with encryption, versioning, access control and state locking, with a distinct key per environment. For an existing deployment migrate state using `terraform init -migrate-state` after configuring the backend. Never lose the original state or share one state key across environments.

## Cleanup

```bash
terraform -chdir=terraform/dev plan -destroy -var-file=terraform.tfvars -out=destroy.tfplan
terraform -chdir=terraform/dev apply destroy.tfplan
```

Repeat for the other environments only if you intend to delete their resources. EC2 and EBS can incur charges. Existing VPCs and subnets are not managed or destroyed by this project.
