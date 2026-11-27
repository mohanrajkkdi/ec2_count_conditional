variable "environment" {
  default = "prod"
}

resource "aws_instance" "instance_provisioning" {
  count = var.environment == "prod" ? 1 : 0
  ami = "ami-0fc4d5701d7d01764"
  instance_type = "t3.micro"
  security_groups = [ "honda-unicorn-linux" ]
  key_name = "honda-unicorn-key"
  tags = {
    Name = "Webserver"
  }
}