resource "local_file" "gitops_agent_deploy_yaml" {
  content  = data.harness_platform_gitops_agent_deploy_yaml.deploy_yaml.yaml
  filename = "${path.module}/.harness/${var.environment}-gitops-agent-deploy.yaml"
}

data "kubectl_file_documents" "manifests" {
  content = data.harness_platform_gitops_agent_deploy_yaml.deploy_yaml.yaml 
}

resource "kubectl_manifest" "namespace" {
    yaml_body = <<YAML
apiVersion: v1
kind: Namespace
metadata:
  name: argocd-harness
YAML
}

#resource "kubectl_manifest" "apply_manifests" {
#  for_each  = data.kubectl_file_documents.manifests.manifests
#  yaml_body = each.value
#  depends_on = [kubectl_manifest.namespace]
#}