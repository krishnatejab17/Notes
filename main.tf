provider "aws" {
  region = "us-east-1"
  shared_credentials_files = ["/home/krishnatejab17/.ssh/id_rsa"]
}


resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  associate_public_ip_address = var.enable_public_ip
  tags = {
    Name = "ExampleInstance"
  }
}

# list variable
resource "aws_iam_user" "example_user" {
  count = length(var.user_names)
  name  = var.user_names[count.index]
}

