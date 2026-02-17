identifier                  = "lab"
db_name                     = "mydb"
engine                      = "mysql"
engine_version              = "8.0.41" # 16.9  17.5
allow_major_version_upgrade = true
parameter_group_family      = "mysql8.0"
       
environment                 = "dev"
backup_retention_period     = 1


instance_class = "db.t4g.micro"

storage_type      = "gp3"
allocated_storage = 30
storage_encrypted = true

username = "mva"
password = "teste123"

blue_green_update = true
apply_immediately = true

db_parameters = [
]