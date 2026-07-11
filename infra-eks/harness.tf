// -- Harness GitOps: create agent, cluster and install operator into the EKS cluster

resource "harness_platform_gitops_agent" "this" {
  # identifier and name use the cluster name so they match
  identifier = module.eks.cluster_name
  name       = module.eks.cluster_name
  type       = "MANAGED_ARGO_PROVIDER"
  operator   = "ARGO"
  project_id = "default_project"
  org_id     = "default"
  
  metadata {
    namespace         = "argocd-harness"
    high_availability = true
    is_namespaced     = false
  }

  tags        = ["repo_url:https://github.com/pedrolarios/eks-cluster", "provider:terraform"]  
}

data "harness_platform_gitops_agent_deploy_yaml" "deploy_yaml" {
  identifier = harness_platform_gitops_agent.this.identifier
  namespace  = "argocd-harness"
  project_id = "default_project"
  org_id     = "default"  
}

resource "harness_platform_gitops_cluster" "this" {
  identifier = module.eks.cluster_name
  agent_id   = try(harness_platform_gitops_agent.this.prefixed_identifier, harness_platform_gitops_agent.this.id)
  project_id = "default_project"
  org_id     = "default"

  request {
    upsert = true
    tags = [
      "repo_url:https://github.com/pedrolarios/eks-cluster",
      "provider:terraform"
    ]    
    cluster {
      server = "https://kubernetes.default.svc"
      name   = module.eks.cluster_name
      config {
        cluster_connection_type = "IN_CLUSTER"
        tls_client_config {
          insecure = true
        }
      }
    }
  }

  lifecycle {
    ignore_changes = [
      request.0.upsert,
      request.0.cluster.0.config.0.bearer_token,
    ]
  }
  #depends_on = [kubectl_manifest.apply_manifests]
}
