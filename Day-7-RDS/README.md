# Day 7: Amazon RDS

This practice configuration creates a private MySQL RDS instance in the
selected VPC in `us-east-1`. Its security group has no inbound rules, so
clients cannot connect until access is explicitly configured. The master
password is managed in AWS Secrets Manager; the secret ARN is a Terraform
output.

RDS, storage, backups, and Secrets Manager can incur charges. This exercise
uses local Terraform state; keep the state file secure and do not commit it.

Run `terraform init`, `terraform plan`, and `terraform apply` from this
directory using the intended AWS credentials. Use `terraform destroy` when
finished. This practice instance has no deletion protection and is deleted
without a final snapshot; destroying it permanently deletes its data.