terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.52.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    harness = {
      source  = "harness/harness"
      version = "0.44.0"
    }
    kubectl = {
      source  = "gavinbunney/kubectl"
      version = ">= 1.14.0"
    }
  }
}
