terraform {
  backend "s3" {
    bucket         = "tfp-terrafrom-backend-new"
    key            = "global/s3/eks/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tfp-terrafrom-eks-cluster-db"
    encrypt        = true
  }
} 