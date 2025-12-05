terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 1.00"
}

resource "yandex_mdb_postgresql_cluster" "this" {
  name                = "app-pg-${var.environment}"
  environment         = "PRODUCTION"
  network_id          = var.network_id
  folder_id           = var.folder_id
  deletion_protection = false

  config {
    version = var.db_version

    resources {
      resource_preset_id = "b2.medium"
      disk_size          = var.db_disk_size
      disk_type_id       = "network-ssd"
    }

    postgresql_config = {}
  }

  host {
    zone      = "ru-central1-a"
    subnet_id = var.subnet_id
  }
}

resource "yandex_mdb_postgresql_database" "this" {
  cluster_id = yandex_mdb_postgresql_cluster.this.id
  owner      = yandex_mdb_postgresql_user.this.name
  name       = "appdb"
}

resource "yandex_mdb_postgresql_user" "this" {
  cluster_id = yandex_mdb_postgresql_cluster.this.id
  name       = var.db_user
  password   = var.db_password
}
