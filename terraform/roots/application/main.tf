# Allow only the M-Motors CloudFront distribution to read frontend objects.
data "aws_iam_policy_document" "cloudfront_s3_access" {
  statement {
    effect    = "Allow"
    actions   = ["s3:GetObject"]
    resources = ["${module.storage.frontend_bucket_arn}/*"]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [module.cloudfront.cloudfront_distribution_arn, module.cloudfront.cloudfront_secondary_distribution_arn]
    }
  }
}

# Grant the M-Motors CloudFront distribution read access to frontend objects.
resource "aws_s3_bucket_policy" "frontend" {
  bucket = module.storage.frontend_bucket_id
  policy = data.aws_iam_policy_document.cloudfront_s3_access.json
}