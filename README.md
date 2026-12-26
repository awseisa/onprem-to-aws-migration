# \# On-Prem to AWS Migration Lab

# 

# Hands-on personal lab: migrating a WordPress application and its MySQL database from an on-prem server (VirtualBox VM) to AWS, with all infrastructure built in Terraform.

# 

# !\[Migrated site running on AWS](docs/migrated-site.png)

# 

# \## Status

# \- \[x] Phase 1: Network foundation (VPC, public/private subnets across 2 AZs, Internet Gateway)

# \- \[x] Phase 2: On-prem simulation (Ubuntu Server VM with Apache, PHP, MySQL, WordPress)

# \- \[x] Phase 3: Security groups, RDS MySQL in private subnets, EC2 application server

# \- \[x] Phase 4: Data and application migration (database dump/restore, files, cutover)

# \- \[ ] Phase 5: Monitoring (CloudWatch), backup/DR (RPO/RTO), S3 for uploads, HTTPS

# 

# \## Architecture

# \- On-prem: VirtualBox VM running Apache, PHP, MySQL and WordPress

# \- AWS (eu-central-1): VPC with 2 public and 2 private subnets across 2 AZs

# \- App tier: EC2 t3.micro in a public subnet (HTTP open, SSH restricted to my IP)

# \- Data tier: RDS MySQL 8.4 (db.t3.micro) in private subnets, reachable only from the app security group

# 

# \## Design decisions

# \- Multi-AZ subnet layout for future high availability

# \- Database not publicly accessible

# \- No NAT Gateway, to control cost

# \- RDS on MySQL 8.4 to avoid paid Extended Support on 8.0

# \- Infrastructure as Code only; `terraform destroy` after each session

# 

# \## Migration steps

# 1\. Assessment of the on-prem environment (see `docs/assessment.md`)

# 2\. Build the AWS infrastructure with Terraform

# 3\. Dump the database and archive the WordPress files

# 4\. Replace the old site URL in the dump, restore into RDS, restore files on EC2

# 5\. Update `wp-config.php` to point to RDS, verify the site

# 

# \## Tech

# AWS (EC2, RDS, VPC, Security Groups), Terraform, Linux, Apache, PHP, MySQL, Git

