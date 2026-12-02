output "master_public_ip" {
  value       = aws_instance.k3s_master.public_ip
  description = "IP pública del nodo Master K3s"
}

output "mongodb_private_ip" {
  value       = aws_instance.mongodb.private_ip
  description = "IP privada de MongoDB"
}

output "rds_endpoint" {
  value       = aws_db_instance.sqlserver.address
  description = "Endpoint de Amazon RDS SQL Server"
}

output "frontend_url" {
  value       = "http://${aws_instance.k3s_master.public_ip}:30080"
  description = "URL del Frontend (si está desplegado)"
}

output "backend_ba_url" {
  value       = "http://${aws_instance.k3s_master.public_ip}:30800/docs"
  description = "URL del Backend Analítico (FastAPI Swagger)"
}

output "backend_url" {
  value       = "http://${aws_instance.k3s_master.public_ip}:30885/swagger-ui/index.html"
  description = "URL del Backend Principal (Spring Boot Swagger)"
}

output "cluster_status" {
  depends_on  = [terraform_data.wait_for_k3s_nodes]
  value       = "LISTO: ${length(local.workers) + 1}/${length(local.workers) + 1} nodos conectados y Ready (K3s ${var.k3s_version})."
  description = "Estado del cluster K3s"
}

output "deployment_status" {
  depends_on  = [terraform_data.run_deploy_script]
  value       = "✅ Despliegue completado automáticamente. Bases de datos inicializadas y aplicaciones en Kubernetes."
  description = "Estado del despliegue automático"
}

output "deployment_note" {
  value       = "⏱️ La aplicación se está inicializando. Espera 2-3 minutos antes de acceder a las URLs."
  description = "Nota importante"
}