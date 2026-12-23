# Authenticate CloudFront requests to the private S3 frontend bucket.
resource "aws_cloudfront_origin_access_control" "frontend" {
  name                              = "m-motors-frontend-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# Use the optimized cache policy for the frontend distribution provided by AWS.
data "aws_cloudfront_cache_policy" "optimized" {
  name = "Managed-CachingOptimized"
}


resource "aws_cloudfront_distribution" "frontend" {
  enabled             = true
  default_root_object = "index.html"
  # Limit edge locations to control distribution costs.
  price_class = "PriceClass_100"

  origin {
    domain_name              = var.frontend_bucket_regional_domain_name
    origin_id                = "m-motors-frontend-s3"
    origin_access_control_id = aws_cloudfront_origin_access_control.frontend.id
  }

  default_cache_behavior {
    cache_policy_id        = data.aws_cloudfront_cache_policy.optimized.id
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    target_origin_id       = "m-motors-frontend-s3"
    viewer_protocol_policy = "redirect-to-https"
    compress               = true

  }

  # Allow the frontend to be accessed from any geographic location.
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }


}



resource "aws_cloudfront_distribution" "frontend_secondary" {
  enabled             = true
  default_root_object = "index.html"
  # Limit edge locations to control distribution costs.
  price_class = "PriceClass_100"

  origin {
    domain_name              = var.frontend_bucket_regional_domain_name
    origin_id                = "m-motors-frontend-s3"
    origin_access_control_id = aws_cloudfront_origin_access_control.frontend.id
  }

  default_cache_behavior {
    cache_policy_id        = data.aws_cloudfront_cache_policy.optimized.id
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    target_origin_id       = "m-motors-frontend-s3"
    viewer_protocol_policy = "redirect-to-https"
    compress               = true

  }

  # Allow the frontend to be accessed from any geographic location.
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }
  viewer_certificate {
    cloudfront_default_certificate = true
  }


}


