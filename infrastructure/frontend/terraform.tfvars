# Copy to terraform.tfvars. Do not commit terraform.tfvars.

aws_region  = "ap-southeast-2"
environment = "dev"
application = "cdec-alpha-terraform-state-pb060"

acm_certificate_arn = "arn:aws:acm:ap-southeast-2:324673386079:certificate/6aededc3-52d5-4ddd-b5d3-f6f0a665b62a"

# Use a domain you own — example.com is reserved by AWS and will fail
dns_zone_name   = "cloudpilot.sbs"
dns_record_name = "www.cloudpilot.sbs"
