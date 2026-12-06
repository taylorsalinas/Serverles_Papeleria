resource "aws_api_gateway_rest_api" "inventario" {
  name        = "cloud-inventario-terraform"
  description = "Laboratorio SISE - API de inventario en FLOCI"
}

resource "aws_api_gateway_resource" "proxy" {
  rest_api_id = aws_api_gateway_rest_api.inventario.id
  parent_id   = aws_api_gateway_rest_api.inventario.root_resource_id
  path_part   = "{proxy+}"
}

resource "aws_api_gateway_method" "proxy" {
  rest_api_id   = aws_api_gateway_rest_api.inventario.id
  resource_id   = aws_api_gateway_resource.proxy.id
  http_method   = "ANY"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "lambda_proxy" {
  rest_api_id             = aws_api_gateway_rest_api.inventario.id
  resource_id             = aws_api_gateway_resource.proxy.id
  http_method             = aws_api_gateway_method.proxy.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.inventario.invoke_arn
}

resource "aws_lambda_permission" "api_gateway" {
  statement_id  = "AllowApiGatewayInvokeTerraform"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.inventario.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.inventario.execution_arn}/*/*/*"
}

resource "aws_api_gateway_deployment" "inventario" {
  rest_api_id = aws_api_gateway_rest_api.inventario.id
  triggers = {
    redeployment = sha1(jsonencode({
      resource    = aws_api_gateway_resource.proxy.id
      method      = aws_api_gateway_method.proxy.id
      integration = aws_api_gateway_integration.lambda_proxy.id
    }))
  }
  lifecycle {
    create_before_destroy = true
  }
  depends_on = [aws_api_gateway_integration.lambda_proxy, aws_lambda_permission.api_gateway]
}

resource "aws_api_gateway_stage" "dev" {
  rest_api_id   = aws_api_gateway_rest_api.inventario.id
  deployment_id = aws_api_gateway_deployment.inventario.id
  stage_name    = "dev"
}
