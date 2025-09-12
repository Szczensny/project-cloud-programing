output "lb_endpoint" {
  value = aws_lb.application_lb.dns_name
}

output "cdn_url" {
  value = aws_cloudfront_distribution.cf.domain_name
}
