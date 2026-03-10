variable "ami" {
    description = "AMI ID for EC2 instances"
    type        = string
    # Amazon Linux 2 AMI in ap-southeast-2
    default     = "ami-0625c9741c58794b1"
}
variable "instance_type" {
    description = "EC2 instance type"
    type = string
    default = "t3.small"
}
variable "key_name" {
    description = "EC2 Key Pair name"
    type = string
    default = "lab_key"
}
variable "sg_name" {
    description = "Security Group name"
    type = string
    default = "lab-sg"
}

variable "instance_count" {
    description = "Number of EC2 instances to launch"
    type = number
    default = 2
}
variable "region" {
    description = "AWS region"
    type        = string
    default     = "ap-southeast-2"
}
