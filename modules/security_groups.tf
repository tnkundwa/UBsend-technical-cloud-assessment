# 1. Create the Database Security Group container
resource "aws_security_group" "db_sg" {
  name        = "rds-postgres-sg"
  description = "Allow inbound database traffic from the application tier"
  vpc_id      = aws_vpc.main.id

  # Prevents dependency errors if you ever rename or replace the SG
  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "rds-postgres-sg"
  }
}

# 2. Allow inbound traffic ONLY from your app's security group
resource "aws_vpc_security_group_ingress_rule" "allow_app_to_db" {
  security_group_id            = aws_security_group.db_sg.id
  description                  = "PostgreSQL access from App SG"
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.app_sg.id
}

# 3. Restrict outbound traffic (Databases rarely need outbound internet access)
resource "aws_vpc_security_group_egress_rule" "db_egress" {
  security_group_id = aws_security_group.db_sg.id
  description       = "Allow outbound traffic within VPC only"
  ip_protocol       = "-1"
  cidr_ipv4         = var.vpc_cidr_block
}

# 4. Attach the Security Group to your RDS instance
resource "aws_db_instance" "postgres" {
  identifier             = "app-database"
  engine                 = "postgres"
  instance_class         = "db.t4g.micro"
  allocated_storage      = 20
  username               = "dbadmin"
  manage_master_user_password = true

  vpc_security_group_ids = [aws_security_group.db_sg.id]
  db_subnet_group_name   = var.db_subnet_group_name
  publicly_accessible    = false
}

# 1. Create the Security Group
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow HTTP, HTTPS, and restricted SSH inbound traffic"
  vpc_id      = aws_vpc.main.id # Replace with your VPC ID or data source

  tags = {
    Name = "web-server-sg"
  }
}

# 2. Inbound Rules (Ingress)
resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.web_sg.id
  description       = "Allow HTTP from anywhere"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_https" {
  security_group_id = aws_security_group.web_sg.id
  description       = "Allow HTTPS from anywhere"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.web_sg.id
  description       = "Allow SSH from admin IP only"
  cidr_ipv4         = "203.0.113.50/32" # Replace with your public IP
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

# 3. Outbound Rule (Egress)
resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.web_sg.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # Equivalent to all protocols and ports
}
