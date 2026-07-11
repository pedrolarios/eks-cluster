provider "aws" {
  region = var.region
}

provider "harness" {
  endpoint         = "https://app.harness.io/gateway"
  account_id       = "MbnY4RBqSVmR2JRsxBGU1g"
  platform_api_key = var.harness_platform_api_key
}

data "aws_eks_cluster_auth" "main" {
  name = module.eks.cluster_name
}

provider "kubectl" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
  token                  = data.aws_eks_cluster_auth.main.token
  load_config_file       = false
}
