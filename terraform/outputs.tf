output "website_url" {
  description = "The URL of the live website"
  value       = "http://${aws_s3_bucket_website_configuration.website_config.website_endpoint}"
}
