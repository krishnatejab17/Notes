variable "ami_id" {
  description = "The ID of the AMI to use for the instance"
  type        = string
  default     = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI
}
variable "instance_type" {
  description = "The type of instance to use"
  type        = string
  default     = "t2.micro"    
}

variable "enable_public_ip" {
  description = "Whether to assign a public IP to the instance"
  type        = bool
  default     = true
}
variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}           

variable "user_names" {
  description = "List of IAM user names to create"
  type        = list(string)
  default     = ["user1", "user2"]  
}

# Map variable
#use case: different instance types for different environments
#e.g., dev = t2.micro, staging = t2.small, prod = t2.medium
#access with var.instance_types["dev"]
#
/* variable "instance_types" {
    type = map(string)
    description = "Map of instance types for different environments"
    default = {
        dev     = "t2.micro"
        staging = "t2.small"
        prod    = "t2.medium"
    }       
  
} */

variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}
  
variable "environment" {
  description = "The environment for the resources"
  type        = string
}
