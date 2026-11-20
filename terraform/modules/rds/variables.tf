variable "rds_security_group_id" {
  type        = string
  description = "The ID of the RDS security group"
}

variable "private_subnet_db_ids" {
  type        = map(string)
  description = "The IDs of the private subnets for the RDS"
}