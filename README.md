# On-Prem to AWS Migration Lab

Hands-on personal lab: migrating a sample on-prem web application and database to AWS, built with Terraform.

## Status
- [x] Phase 1: Network foundation (VPC, public/private subnets across 2 AZs, Internet Gateway)
- [ ] Phase 2: On-prem simulation (local VM with app + database)
- [ ] Phase 3: Security groups, RDS (private subnets), EC2 application tier
- [ ] Phase 4: Data and application migration, cutover and rollback plan
- [ ] Phase 5: Monitoring (CloudWatch), backup/DR (RPO/RTO), cost review

## Architecture
(diagram to be added)

## Design decisions
- Multi-AZ subnets for high availability
- No NAT Gateway during the lab to control cost
- Infrastructure as Code only, no manual console changes

## Tech
AWS (eu-central-1), Terraform
