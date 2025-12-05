output "bucket_name" {
  value = yandex_storage_bucket.this.bucket
}

output "sa_static_access_key_id" {
  value = yandex_iam_service_account_static_access_key.this.access_key
}

output "sa_static_secret_key" {
  value     = yandex_iam_service_account_static_access_key.this.secret_key
  sensitive = true
}
