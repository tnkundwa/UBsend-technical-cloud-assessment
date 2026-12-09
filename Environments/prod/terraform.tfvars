environment     = "prod"
aws_region      = "eu-central-1" # Or your primary production region


vpc_cidr             = "10.10.0.0/16"
availability_zones   = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]

instance_type        = "m6i.large"
asg_min_size         = 3
asg_desired_capacity = 3
asg_max_size         = 12

db_instance_class          = "db.r6g.large"
db_multi_az                = true
db_allocated_storage       = 100
db_max_allocated_storage   = 500
db_backup_retention_period = 30
db_deletion_protection     = true
db_skip_final_snapshot     = false