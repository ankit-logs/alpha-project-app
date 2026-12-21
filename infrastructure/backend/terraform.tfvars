aws_region   = "ap-southeast-2"
environment  = "dev"
project_name = "cdec-alpha"
cluster_name = "cdec-eks-dev"

# VPC
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.20.0/24"]

availability_zones = ["ap-southeast-2a", "ap-southeast-2b"]

single_nat_gateway = true

# EKS
kubernetes_version  = "1.34"
node_instance_types = ["c7i-flex.large"]
desired_size        = 2
min_size            = 1
max_size            = 3

cluster_endpoint_public_access  = true
cluster_endpoint_private_access = true

cluster_endpoint_public_access_cidrs = ["0.0.0.0/0"]

cluster_admin_iam_role_names    = []
cluster_admin_principal_arns    = []
include_caller_as_cluster_admin = true

additional_tags = {
  Owner = "platform-team"
}

# ALB Ingress
enable_alb_ingress = true
ingress_host       = "api.cloudpilot.sbs"
alb_name           = "cdec-alpha-alb"

# CloudFront certificate
cloudfront_acm_certificate_arn = "arn:aws:acm:us-east-1:324673386079:certificate/e138e99d-f7ca-48ff-9fb3-0a9812151c46"

# ALB certificate
alb_acm_certificate_arn = "arn:aws:acm:ap-southeast-2:324673386079:certificate/6aededc3-52d5-4ddd-b5d3-f6f0a665b62a"
