output "cloudfront_distribution_arn" {
  value = aws_cloudfront_distribution.frontend.arn
}

output "cloudfront_secondary_distribution_arn" {
  value = aws_cloudfront_distribution.frontend_secondary.arn
}