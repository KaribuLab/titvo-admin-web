variable "bucket_name" {
  type        = string
  description = "Name of the private S3 bucket serving the SPA static assets"
}

variable "api_gateway_domain_name" {
  type        = string
  description = "execute-api domain name of the account API Gateway (no protocol prefix, no stage path — origin_path carries the stage)"
}

variable "common_tags" {
  type        = map(string)
  description = "Common resource tags"
}

variable "domain_name" {
  type        = string
  default     = ""
  description = "Optional custom domain (CloudFront alias) for the admin console, e.g. admin.example.com. Empty keeps the default *.cloudfront.net domain only."
}

variable "acm_certificate_arn" {
  type        = string
  default     = ""
  description = "ARN of an ISSUED ACM certificate in us-east-1 covering domain_name. Required when domain_name is set."

  validation {
    condition     = var.acm_certificate_arn == "" || can(regex("^arn:aws[a-z-]*:acm:us-east-1:[0-9]{12}:certificate/.+$", var.acm_certificate_arn))
    error_message = "acm_certificate_arn must be an ACM certificate ARN in us-east-1 (CloudFront only accepts certificates from that region)."
  }
}
