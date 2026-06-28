output "namespace" {
  value = kubernetes_namespace.mario.metadata[0].name
}

output "service_name" {
  value = kubernetes_service.mario_service.metadata[0].name
}