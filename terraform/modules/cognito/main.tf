# Manage application users with email authentication.
resource "aws_cognito_user_pool" "main" {
  name = "m-motors-users"

  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]

  password_policy {
    minimum_length    = 12
    require_lowercase = true
    require_uppercase = true
    require_numbers   = true
    require_symbols   = true
  }

  
}

# Allow the web application to use the Cognito User Pool.
resource "aws_cognito_user_pool_client" "web" {
  name         = "m-motors-web"
  user_pool_id = aws_cognito_user_pool.main.id

  # Public web client: no client secret.
  generate_secret = false
}


