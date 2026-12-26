\# On-Prem Assessment



\## Environment

\- Hypervisor: VirtualBox (VM: onprem-wp)

\- OS: Ubuntu Server Ubuntu 26.04.1 LTS

\- Resources: <2> vCPU, <4096> RAM, <30GB> disk



\## Application stack

\- Web server: Apache <2.4.66 (Ubuntu)>

\- PHP: <8.5.4 (cli) (built: Dec  6 2026 23:31:12) (NTS)>

\- Database: MySQL <Ver 8.4.13-0ubuntu0.26.04.1 for Linux on x86\_64 ((Ubuntu))> (local, same VM)

\- Application: WordPress <Zend Engine v4.5.4, Copyright (c) Zend Technologies>



\## Data size

\- Web root: <size>

\- Uploads: <size>

\- Database (wpdb): <size> MB

\- Published posts/pages: <count>



\## Network and dependencies

\- Ports in use: 80 (HTTP), 3306 (MySQL, local only)

\- App and database on the same host

\- No TLS, no load balancer, no backups configured



\## Risks / gaps

\- Single server (no HA), no backup or DR

\- DB and app tightly coupled on one host



\## Target on AWS (plan)

\- EC2 for the application tier (public subnet behind a security group)

\- RDS MySQL in private subnets

\- Uploads on EC2 first, S3 later as an improvement

\- Backup via AWS Backup, monitoring via CloudWatch



\## Migration approach

1\. Build target infrastructure with Terraform

2\. Migrate DB (dump and restore, or DMS), then files

3\. Test, cutover, rollback plan

## Results

- Migrated WordPress (Apache/PHP) from a VirtualBox VM to EC2 (t3.micro) and MySQL to RDS (db.t3.micro, MySQL 8.4)
- Infrastructure deployed with Terraform: VPC, public/private subnets, security groups, EC2, RDS
- Database sits in private subnets and accepts connections only from the app security group
- Data moved: database dump about 1.3 MB, WordPress files archive about 42 MB
- Verified after cutover: <number> published posts (same as on-prem), media image displays, pages load, admin login works
- Duration: <about X hours> from first terraform apply to a working site
- Lessons learned:
  - Terraform variables must be updated before apply, otherwise the placeholder password is used
  - WordPress stores its site URL in the database, so the dump must be edited before restore
  - RDS MySQL 8.0 triggers paid Extended Support, so 8.4 was used