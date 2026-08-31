data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

resource "aws_instance" "app" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_a.id
  vpc_security_group_ids      = [aws_security_group.app.id]
  associate_public_ip_address = true

  user_data_replace_on_change = true
  iam_instance_profile        = aws_iam_instance_profile.app.name

  metadata_options {
    http_tokens = "required"
  }

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    yum update -y
    yum install -y docker git

    systemctl enable docker
    systemctl start docker

    git clone --depth 1 https://github.com/RobelRH/aws-cloud-architecture.git /opt/aws-cloud-architecture

    cd /opt/aws-cloud-architecture/app

    docker build -t aws-cloud-app .

    DB_PASSWORD=$(aws ssm get-parameter \
      --name "/portfolio/cloud-architecture/db/password" \
      --with-decryption \
      --region "${var.aws_region}" \
      --query "Parameter.Value" \
      --output text)

    docker run \
      -d \
      --restart unless-stopped \
      --name aws-cloud-app \
      -p 80:80 \
      -e DB_HOST="${aws_db_instance.postgres.address}" \
      -e DB_NAME="cloudapp" \
      -e DB_USER="${var.db_username}" \
      -e DB_PASSWORD="$DB_PASSWORD" \
      aws-cloud-app
  EOF

  root_block_device {
    volume_type = "gp3"
    volume_size = 8
    encrypted   = true
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-app"
  }
}

resource "aws_instance" "app_b" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public_b.id
  vpc_security_group_ids      = [aws_security_group.app.id]
  associate_public_ip_address = true
  user_data_replace_on_change = true
  iam_instance_profile        = aws_iam_instance_profile.app.name

  metadata_options {
    http_tokens = "required"
  }

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    yum update -y
    yum install -y docker git

    systemctl enable docker
    systemctl start docker

    git clone --depth 1 https://github.com/RobelRH/aws-cloud-architecture.git /opt/aws-cloud-architecture

    cd /opt/aws-cloud-architecture/app

    docker build -t aws-cloud-app .

    DB_PASSWORD=$(aws ssm get-parameter \
      --name "/portfolio/cloud-architecture/db/password" \
      --with-decryption \
      --region "${var.aws_region}" \
      --query "Parameter.Value" \
      --output text)
  
    docker run \
      -d \
      --restart unless-stopped \
      --name aws-cloud-app \
      -p 80:80 \
      -e DB_HOST="${aws_db_instance.postgres.address}" \
      -e DB_NAME="cloudapp" \
      -e DB_USER="${var.db_username}" \
      -e DB_PASSWORD="$DB_PASSWORD" \
      aws-cloud-app
  EOF

  root_block_device {
    volume_type = "gp3"
    volume_size = 8
    encrypted   = true
  }

  tags = {
    Name = "${var.project_name}-${var.environment}-app-b"
  }
}