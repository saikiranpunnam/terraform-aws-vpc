locals {
  common_name = "${var.project}-${var.environment}"

  common_tags = {
    Project     = var.project
    Environment = var.environment
    terraform   = "true"
  }

  availability_zones = slice(data.aws_availability_zones.available.names, 0, 2)
}