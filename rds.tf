resource "aws_db_instance" "mydbterraform" {
  identifier                  = "${var.identifier}-${var.engine}-${var.environment}"
  db_name                     = var.db_name
  engine                      = var.engine
  engine_version              = var.engine_version
  allow_major_version_upgrade = var.allow_major_version_upgrade
  parameter_group_name        = aws_db_parameter_group.parameter_group.name
  #option_group_name                = aws_db_option_group.example.name
  backup_retention_period     = var.backup_retention_period

  instance_class = var.instance_class

  storage_type      = var.storage_type
  allocated_storage = var.allocated_storage
  storage_encrypted = var.storage_encrypted

  username = var.username
  # manage_master_user_password = true
  password = var.password


  skip_final_snapshot = var.skip_final_snapshot
  apply_immediately   = var.apply_immediately

  tags = {
    teste = "teste"
    managed = "terraform"
  }
#Ativando o deployment do Blue/Green 
  blue_green_update {
    enabled = var.blue_green_update
  }

}