terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 1.00"
}

resource "yandex_vpc_network" "this" {
  name = "app-network-${var.environment}"
}

resource "yandex_vpc_subnet" "this" {
  name           = "app-subnet-${var.environment}"
  zone           = var.default_zone
  network_id     = yandex_vpc_network.this.id
  v4_cidr_blocks = [var.network_cidr]
}
