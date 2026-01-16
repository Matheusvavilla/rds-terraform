identifier             = "labmva"
db_name                = "mydb"
engine                 = "mysql"
engine_version         = "8.4"
parameter_group_family = "mysql8.4"
environment            = "dev"

instance_class = "db.t4g.micro"

storage_type      = "gp2"
allocated_storage = 10

username = "mva"

db_parameters = [
  {
    name  = "character_set_server"
    value = "utf8"
  },
  {
    name  = "character_set_client"
    value = "utf8"
  },
  {
    name         = "binlog_format"
    value        = "row"
    apply_method = "immediate"
  },
  {
    name         = "group_replication_recovery_use_ssl"
    value        = "1"
    apply_method = "immediate"
  }
]


