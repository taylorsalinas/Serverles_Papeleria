resource "aws_lambda_function" "inventario" {
  function_name    = "cloud-inventario-tf"
  runtime          = "python3.12"
  handler          = "app.handler"
  filename         = "../dist/function.zip"
  source_code_hash = filebase64sha256("../dist/function.zip")
  role             = aws_iam_role.lambda_role.arn
  timeout          = 15
  memory_size      = 256

  environment {
    variables = {
      STORE        = "dynamodb"
      TABLE_NAME   = aws_dynamodb_table.productos.name
      DDB_ENDPOINT = "http://floci:4566"
    }
  }

  depends_on = [aws_iam_role_policy.lambda_permissions]
}
