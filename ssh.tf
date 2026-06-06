resource "aws_key_pair" "cmtr-n4gamer9-keypair" {
  key_name   = "cmtr-n4gamer9-keypair"
  public_key = var.ssh_key

  tags = {
    Project = var.project_name
    ID      = var.project_id
  }
}