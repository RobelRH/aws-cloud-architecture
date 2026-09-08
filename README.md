# AWS Highly Available Cloud Architecture - AWS

A hands-on AWS project demonstrating the design and deployment of a highly available, secure, and infrastructure-as-code managed web application environment.

The infrastructure is provisioned using Terraform and runs a Dockerized Flask application connected to PostgreSQL on Amazon RDS for PostgreSQL.

## Architecture Diagram of the System

![AWS Highly Available Cloud Architecture](diagrams/aws-architecture.png)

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

```

## Deployment

### EC2 Application Instances

Two application instances run across separate Availability Zones to support high availability.

![EC2 Application Instances](docs/screenshots/01-ec2-instances.jpg)

### Application Load Balancer

Both EC2 instances are registered with the ALB target group and pass health checks.

![ALB Healthy Targets](docs/screenshots/02-alb-targets.jpg)

### PostgreSQL Connectivity

The application successfully connects to Amazon RDS PostgreSQL and performs database operations.

![PostgreSQL Connectivity](docs/screenshots/03-postgresql-db.jpg)

### CloudWatch Monitoring

Amazon CloudWatch monitors the ALB target group for unhealthy application targets.

![CloudWatch Alarm](docs/screenshots/04-cloudwatch-alarm.jpg)