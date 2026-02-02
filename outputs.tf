output "website_url" {
  description = "The Public URL of the Load Balancer"
  value       = "http://${aws_lb.app_lb.dns_name}"
}