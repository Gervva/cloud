terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 1.00"
}

resource "yandex_compute_instance" "this" {
  name              = "app-vm-${var.environment}"
  platform_id       = "standard-v1"
  service_account_id = var.service_account_id

  resources {
    cores  = var.vm_cores
    memory = var.vm_memory
  }

  boot_disk {
    initialize_params {
      image_id = var.vm_image_id
      size     = 20
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file("~/.ssh/id_rsa.pub")}"
    user-data = <<EOF2
#cloud-config
write_files:
  - path: /etc/app.env
    permissions: "0600"
    owner: root:root
    content: |
      DB_HOST=${var.db_host}
      DB_PORT=${var.db_port}
      DB_NAME=${var.db_name}
      DB_USER=${var.db_user}
      DB_PASSWORD=${var.db_password}
      BUCKET_NAME=${var.bucket_name}
EOF2
  }
}
