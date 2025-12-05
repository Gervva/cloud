variable "environment" {
  type = string
}

variable "network_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "db_version" {
  type = string
}

variable "db_disk_size" {
  type = number
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "folder_id" {
  type = string
}
