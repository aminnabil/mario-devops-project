terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

resource "kubernetes_namespace" "mario" {
  metadata {
    name = "mario"
  }
}

resource "kubernetes_deployment" "mario_app" {
  metadata {
    name      = "mario-app"
    namespace = kubernetes_namespace.mario.metadata[0].name

    labels = {
      app = "mario-app"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "mario-app"
      }
    }

    template {
      metadata {
        labels = {
          app = "mario-app"
        }
      }

      spec {
        container {
          name  = "mario-app"
          image = var.image_name
	  image_pull_policy = "IfNotPresent"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "mario_service" {
  metadata {
    name      = "mario-service"
    namespace = kubernetes_namespace.mario.metadata[0].name
  }

  spec {
    selector = {
      app = "mario-app"
    }

    port {
      port        = 80
      target_port = 80
      node_port   = 30080
    }

    type = "NodePort"
  }
}