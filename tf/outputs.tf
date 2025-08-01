output "lb_endpoint" {
  value = aws_lb.application_lb.dns_name
}
