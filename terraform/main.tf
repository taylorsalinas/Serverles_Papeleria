resource "aws_dynamodb_table" "productos" {
  name         = "productos-sise-terraform"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "sku"

  attribute {
    name = "sku"
    type = "S"
  }

  tags = {
    Proyecto = "SISE-Cloud"
    Entorno  = "Local-FLOCI"
    Curso    = "Desarrollo-Soluciones-Cloud"
  }
}
