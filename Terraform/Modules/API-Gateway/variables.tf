variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "lambda_invoke_arn" {
  description = "Lambda invocation ARN"
  type        = string
}

variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
}