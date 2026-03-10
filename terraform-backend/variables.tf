variable "bucket_name" {
  description = "Optional custom S3 bucket name for Terraform state"
  type        = string
  default     = ""
}

variable "lock_table_name" {
  description = "Optional custom DynamoDB table name for state locking"
  type        = string
  default     = ""
}

variable "environment" {
  description = "Tag value to identify the environment"
  type        = string
  default     = "lab"
}
