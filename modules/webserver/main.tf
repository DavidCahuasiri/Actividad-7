resource "aws_instance" "webserver" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  associate_public_ip_address = true

  user_data = <<-EOT
              #!/bin/bash
              yum update -y
              yum install -y httpd
              echo "<h1>${var.name} seguro</h1>" > /var/www/html/index.html
              systemctl enable httpd
              systemctl start httpd
              EOT

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
}
