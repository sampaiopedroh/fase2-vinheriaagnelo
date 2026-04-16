provider "aws" {
  region = "us-east-1" # Região da AWS
}

# ==========================================================
# 1. BUCKET S3 (Para as fotos das garrafas)
# ==========================================================
resource "aws_s3_bucket" "vinheria_assets" {
  bucket = "vinheria-agnello-assets-3esoa" # Nome único
}

resource "aws_s3_bucket_public_access_block" "allow_public" {
  bucket = aws_s3_bucket.vinheria_assets.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "public_read" {
  depends_on = [aws_s3_bucket_public_access_block.allow_public]
  bucket     = aws_s3_bucket.vinheria_assets.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicRead"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.vinheria_assets.arn}/*"
      }
    ]
  })
}

# ==========================================================
# 2. DYNAMODB (Tabela de Vinhos)
# ==========================================================
resource "aws_dynamodb_table" "tabela_vinhos" {
  name           = "Vinhos"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

# ==========================================================
# 3. COGNITO (Autenticação de Usuários)
# ==========================================================
resource "aws_cognito_user_pool" "pool" {
  name = "VinheriaAgnelloPool"

  username_attributes = ["email"]
  auto_verified_attributes = ["email"]

  password_policy {
    minimum_length = 8
    require_lowercase = true
    require_numbers   = true
    require_symbols   = true
    require_uppercase = true
  }
}

resource "aws_cognito_user_pool_client" "client" {
  name         = "VinheriaAgnelloClient"
  user_pool_id = aws_cognito_user_pool.pool.id

  explicit_auth_flows = [
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  generate_secret = false # Importante para facilitar o Java
}

# ==========================================================
# AUXILIARES
# ==========================================================
resource "random_id" "id" {
  byte_length = 4
}

# Saídas (Outputs) para você copiar para o seu código Java
output "s3_bucket_name" {
  value = aws_s3_bucket.vinheria_assets.id
}

output "cognito_client_id" {
  value = aws_cognito_user_pool_client.client.id
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.tabela_vinhos.name
}