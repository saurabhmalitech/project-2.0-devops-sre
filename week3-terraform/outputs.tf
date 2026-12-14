output "namespace_name" {
  value = kubernetes_namespace.terraform_demo.metadata[0].name
}
output "deployment_name" {
  value = kubernetes_deployment_v1.nginx.metadata[0].name
}
