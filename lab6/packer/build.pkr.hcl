packer {
  required_plugins {
    yandex = {
      version = ">= 1.1.2"
      source  = "github.com/hashicorp/yandex"
    }
    ansible = {
      version = ">= 1.0.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

locals {
  yc_token  = ""
  folder_id = ""
  subnet_id = ""
  yc_zone   = "ru-central1-a"
}

source "yandex" "ubuntu_flask" {
  token                = local.yc_token
  folder_id            = local.folder_id
  source_image_family  = "ubuntu-2204-lts"
  
  image_name        = "flask-nginx-ubuntu"
  image_family      = "flask-web-apps"
  image_description = "Ubuntu 22.04 LTS with Flask"
  
  ssh_username        = "ubuntu"
  use_ipv4_nat        = true
  
  instance_cores      = 2
  instance_mem_gb     = 2
  disk_size_gb        = 20
  disk_type           = "network-hdd"
  
  zone      = local.yc_zone
  subnet_id = local.subnet_id
}

build {
  name    = "yc-flask-image"
  sources = ["source.yandex.ubuntu_flask"]
  
  provisioner "shell" {
    inline = [
      "sudo apt-get update -y",
      "sudo apt-get install -y python3 python3-venv python3-pip git curl software-properties-common",
      "python3 -m pip install --user --upgrade pip",
      "python3 -m pip install --user ansible",
      "echo 'export PATH=$HOME/.local/bin:$PATH' | sudo tee -a /etc/profile.d/ansible.sh >/dev/null",
      ". /etc/profile.d/ansible.sh",
      "mkdir -p /tmp/app"
    ]
  }

  provisioner "file" {
    source      = "../app"
    destination = "/tmp/app/app"
  }

  provisioner "ansible-local" {
    playbook_file     = "../ansible/playbook.yml"
    inventory_file    = "../ansible/inventory.ini"
    role_paths        = ["../ansible/roles/common", "../ansible/roles/app", "../ansible/roles/nginx"]
    group_vars        = "../ansible/vars"
    command           = "/home/ubuntu/.local/bin/ansible-playbook"
    extra_arguments = [
      "--extra-vars", "app_src=/tmp/app/app"
    ]
  }
}