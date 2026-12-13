#Creates Lambda IAM role
resource "aws_iam_role" "lambda" {
  name = "${var.environment}-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

#Attaches permissions to Lambda IAM role
resource "aws_iam_role_policy_attachment" "lambda" {
  role       = aws_iam_role.lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

#Creates Lambda function
resource "aws_lambda_function" "main" {
  function_name = "${var.environment}-webapi"
  role          = aws_iam_role.lambda.arn
  runtime       = var.runtime
  handler       = "index.handler"
  filename      = var.filename

  memory_size = var.memory_size
  timeout     = var.timeout

  vpc_config {
    subnet_ids         = var.private_subnet_ids
    security_group_ids = [var.lambda_security_group_id]
  }

  environment {
    variables = {
      DB_HOST     = var.db_address
      DB_PORT     = tostring(var.db_port)
      DB_USERNAME = var.db_username
      DB_PASSWORD = var.db_password
    }
  }

  depends_on = [
    aws_iam_role_policy_attachment.lambda,
    aws_cloudwatch_log_group.lambda
  ]

  tags = {
    Name = "${var.environment}-webapi"
  }
}

#Creates CloudWatch log group
resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/aws/lambda/${var.environment}-webapi"
  retention_in_days = 30
}