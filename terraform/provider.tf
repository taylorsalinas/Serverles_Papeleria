terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

variable "floci_endpoint" {
  description = "Endpoint de FLOCI accesible desde el contenedor de Terraform en Docker Desktop"
  type        = string
  default     = "http://host.docker.internal:4566"

  validation {
    condition     = var.floci_endpoint == "http://host.docker.internal:4566"
    error_message = "Este laboratorio solo admite FLOCI en http://host.docker.internal:4566."
  }
}

provider "aws" {
  region     = "us-east-1"
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    dynamodb   = var.floci_endpoint
    lambda     = var.floci_endpoint
    apigateway = var.floci_endpoint
    iam        = var.floci_endpoint
    sts        = var.floci_endpoint
  }
}
