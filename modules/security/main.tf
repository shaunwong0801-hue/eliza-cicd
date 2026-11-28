resource "aws_security_group" "lambda" {
  name        = "${var.project}-${var.env}-lambda-sg"
  description = "Lambda: no inbound, HTTPS out to S3 only"
  vpc_id      = var.vpc_id

  # No ingress block: nothing can connect IN to the Lambda over the network.
  # Visitors reach it through the Function URL, which goes via the Lambda service.

  egress {
    description     = "HTTPS to S3 through the gateway endpoint"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list_ids = [var.s3_prefix_list_id]
  }

  tags = {
    Name = "${var.project}-${var.env}-lambda-sg"
  }
}
