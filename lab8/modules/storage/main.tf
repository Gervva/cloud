terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 1.00"
}

resource "yandex_iam_service_account_static_access_key" "this" {
  service_account_id = var.service_account_id
  description        = "static key for object storage ${var.environment}"
}

resource "yandex_storage_bucket" "this" {
  access_key = yandex_iam_service_account_static_access_key.this.access_key
  secret_key = yandex_iam_service_account_static_access_key.this.secret_key

  bucket = var.bucket_name
}