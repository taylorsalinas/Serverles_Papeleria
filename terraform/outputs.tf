output "tabla_productos" {
  description = "Tabla de productos del laboratorio"
  value       = aws_dynamodb_table.productos.name
}

output "arn_tabla" {
  description = "ARN de DynamoDB emulado"
  value       = aws_dynamodb_table.productos.arn
}

output "api_id" {
  description = "Identificador de API Gateway"
  value       = aws_api_gateway_rest_api.inventario.id
}

output "url_host" {
  description = "URL de la API desde Windows/PowerShell"
  value       = "http://localhost:4566/restapis/${aws_api_gateway_rest_api.inventario.id}/${aws_api_gateway_stage.dev.stage_name}/_user_request_"
}

output "url_container" {
  description = "URL de la API para contenedores en la red de Compose"
  value       = "http://floci:4566/restapis/${aws_api_gateway_rest_api.inventario.id}/${aws_api_gateway_stage.dev.stage_name}/_user_request_"
}
