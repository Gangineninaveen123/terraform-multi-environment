terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.18.0" #
    }
  }

# here, we store our state file of terraform in S3 Buckets in aws
# In Terraform, here backend is nothing but state., where we are telling like save the remote_state_file in s3 bucket in aws, and locking is done by the dynamodb_table = "remote-state-file-karthikeya", and key should be stored as, same name given below [key    = "remote-state-demo" ], lets do and see in s3 buckets and dynamodb

# right now, we are not using the dynamo db, as we are locing the state file in s3 native only, by adding [encrypt        = true, and use_lockfile   = true # Enable S3 native state locking], its simple, no need to dynamodb table creation.
  backend "s3" {   # here backend menas -> state or state file, we can consider , for better understanding
          #routing to dev/prod backend check it...
}
}

provider "aws" {
  # Configuration options
}