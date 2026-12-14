module "developer_workstation" {
  source = "../../modules/developer-workstation"

  subnet_id         = data.aws_subnet.dev.id
  security_group_id = data.aws_security_group.dev.id
  ami_id            = "ami-07e2228b15c924cbb"
  workstation_names = ["dev-01", "dev-02", "dev-03", "dev-04"]
}

