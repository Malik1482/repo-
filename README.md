# from repo root
python3 scripts/build_tfvars.py maintenance-requests/sample-maintenance-request.yaml terraform/terraform.tfvars.json
cat terraform/terraform.tfvars.json



cd terraform

terraform init -backend-config="bucket=$BUCKET" -backend-config="key=production/ssm-maintenance terraform.tfstate" -backend-config="region=$REGION" -backend-config="dynamodb_table=$TABLE"


terraform validate
terraform plan -var-file=terraform.tfvars.json -out=tfplan
terraform show -no-color tfplan



terraform apply -var-file=terraform.tfvars.json -auto-approve
# repo-
