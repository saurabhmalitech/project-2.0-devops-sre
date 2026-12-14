resource "kubernetes_namespace" "terraform_demo" {
  metadata {
    name = var.namespace_name
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config/"
}
