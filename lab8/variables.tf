variable "cloud_id" {
  type        = string
  description = "Yandex Cloud cloud ID"
  default     = ""
}

variable "folder_id" {
  type        = string
  description = "Yandex Cloud folder ID"
  default     = ""
}

variable "default_zone" {
  type        = string
  description = "Default availability zone"
  default     = "ru-central1-a"
}

variable "environment" {
  type        = string
  description = "Environment name (dev, stage, prod)"
  default     = "dev"
}

variable "network_cidr" {
  type        = string
  description = "CIDR for subnet"
  default     = "10.10.0.0/24"
}

variable "vm_cores" {
  type        = number
  default     = 2
}

variable "vm_memory" {
  type        = number
  default     = 4
}

variable "vm_image_id" {
  type        = string
  description = "Image ID for compute instance"
  default     = "fd8ba9d5mfvlncknt2kd"
}

variable "db_version" {
  type        = string
  default     = "15"
}

variable "db_disk_size" {
  type        = number
  default     = 20
}

variable "db_user" {
  type        = string
  default     = "appuser"
}

variable "db_password" {
  type        = string
  sensitive   = true
  default     = "12345678"
}

variable "bucket_name" {
  type        = string
  default     = "my-tf-app-bucket-dev"
}

variable "service_account_name" {
  type        = string
  default     = "tf-app-sa"
}
