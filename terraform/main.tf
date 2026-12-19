resource "aws_s3_bucket" "example" {
  bucket = "my-insecure-demo-bucket-0782"

  tags = {
    Name = "Insecure Demo Bucket"
  }
}

resource "aws_security_group" "allow_ssh" {
  name        = "allow-ssh-demo"
  description = "Insecure SSH access for security scanning demo"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}