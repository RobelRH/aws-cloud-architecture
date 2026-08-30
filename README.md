# AWS Highly Available Cloud Architecture

A hands-on AWS portfolio project demonstrating the design and deployment of a highly available, secure, and infrastructure-as-code managed web application environment.

The infrastructure is provisioned using Terraform and runs a Dockerized Flask application connected to PostgreSQL on Amazon RDS.

## Architecture

The lab environment consists of:

- Custom AWS VPC
- Two Availability Zones
- Public subnets for the Application Load Balancer
- Two EC2 application instances
- Application Load Balancer
- Private database subnets
- Amazon RDS PostgreSQL
- Dockerized Flask application
- IAM role and EC2 instance profile
- AWS Systems Manager Parameter Store for application secrets
- Amazon CloudWatch monitoring
- Terraform for Infrastructure as Code

## Architecture Flow

```text
                         Internet
                            |
                            v
                Application Load Balancer
                     /              \
                    /                \
                   v                  v
              EC2 App A          EC2 App B
               AZ-1a               AZ-1b
                  \                  /
                   \                /
                    v              v
                    Amazon RDS PostgreSQL
                     Private DB Subnets

EC2 IAM Role
     |
     v
SSM Parameter Store
     |
     +----> Database password retrieved at runtime