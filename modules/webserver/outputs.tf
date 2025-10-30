output "public_ip" {
  description = "IP pública de la instancia"
  value       = aws_instance.webserver.public_ip
}
