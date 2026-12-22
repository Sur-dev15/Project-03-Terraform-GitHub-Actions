
resource "aws_iam_role" "ec2_role" {
  name = "project03-${var.environment}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "project03-${var.environment}-instance-profile"
  role = aws_iam_role.ec2_role.name
}

resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name

  associate_public_ip_address = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    dnf update -y
    dnf install -y nginx

    systemctl enable nginx
    systemctl start nginx

    cat > /usr/share/nginx/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html>
    <head>
      <title>GUVI Project 03</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          text-align: center;
          background: #eef2f7;
          padding: 80px;
        }
        .container {
          background: white;
          padding: 40px;
          border-radius: 12px;
          max-width: 650px;
          margin: auto;
        }
        h1 { color: #1565c0; }
      </style>
    </head>
    <body>
      <div class="container">
        <h1>Welcome to GUVI Project 03!</h1>
        <h2>AWS Infrastructure Automation</h2>
        <p>Deployed using Terraform and GitHub Actions.</p>
        <p>Web Server: Nginx</p>
        <p>Cloud Provider: Amazon Web Services</p>
        <p>Environment: Development</p>
      </div>
    </body>
    </html>
    HTML
  EOF

  user_data_replace_on_change = true

  tags = {
    Name        = "project03-${var.environment}-web-server"
    Environment = var.environment
  }
}

resource "aws_eip" "web" {
  domain   = "vpc"
  instance = aws_instance.web.id

  tags = {
    Name = "project03-${var.environment}-eip"
  }
}
