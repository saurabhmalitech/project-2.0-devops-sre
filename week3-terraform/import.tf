resource "kubernetes_namespace" "manual_demo" {
  metadata {
    name = "manual-demo"
  }
}
