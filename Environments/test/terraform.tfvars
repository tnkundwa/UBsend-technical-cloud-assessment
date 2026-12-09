environment         = "test"
aws_region          = "eu-central-1"

vpc_cidr             = "10.10.0.0/16"
availability_zones   = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]

instance_type       = "t3.small"
desired_capacity    = 1

db_instance_class   = "db.t4g.micro"
multi_az            = false
deletion_protection = false
skip_final_snapshot = true


tags = {
  Environment = "test"
  ManagedBy   = "Terraform"
}
