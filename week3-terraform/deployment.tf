resource "kubernetes_deployment_v1" "nginx" {
  metadata {
    name      = "nginx-deployment"
    namespace = kubernetes_namespace.terraform_demo.metadata[0].name

    labels = {
      app = "nginx"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "nginx"
      }
    }

    template {
      metadata {
        labels = {
          app = "nginx"
        }
      }
      spec {
        container {
          image = "nginx:latest"
          name  = "nginx"
        }
      }
    }
  }
}
