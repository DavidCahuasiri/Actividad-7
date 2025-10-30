output "webserver_ips" {
  description = "IPs públicas de las instancias web"
  value       = { for k, m in module.webservers : k => m.public_ip }
}
