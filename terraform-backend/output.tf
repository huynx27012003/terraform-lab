output "state_bucket" {
  description = "S3 bucket storing the Terraform state"
  value       = aws_s3_bucket.tf_state.bucket
}

output "lock_table" {
  description = "DynamoDB table used for state locking"
  value       = aws_dynamodb_table.tf_lock.name
}
