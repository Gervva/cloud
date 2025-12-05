output "db_host" {
  value = yandex_mdb_postgresql_cluster.this.host[0].fqdn
}

output "db_port" {
  value = 6432
}

output "db_name" {
  value = yandex_mdb_postgresql_database.this.name
}
