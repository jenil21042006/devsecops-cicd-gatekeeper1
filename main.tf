
resource "aws_s3_bucket" "insecure_bucket" {
  bucket = "devsecops-gatekeeper-test-bucket-2026"
}

resource "aws_security_group" "insecure_sg" {
  name        = "insecure-test-security-group"
  description = "Intentionally insecure security group"

  ingress {
    description = "Allow SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
