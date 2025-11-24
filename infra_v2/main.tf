# main.tf
provider "aws" {
  region                      = "us-east-1"
  skip_credentials_validation = true # Dispensa o uso de credenciais reais da AWS
  skip_requesting_account_id  = true
  access_key                  = "mock_access_key"
  secret_key                  = "mock_secret_key"
}

# Nossa máquina de desenvolvimento
resource "aws_instance" "app_server" {
  ami           = "ami-0742b4e673072066f" # Ubuntu Server
  instance_type = "t3.micro"              # Mais barata
  
  root_block_device {
    volume_size = 8 # 8GB
  }
}
