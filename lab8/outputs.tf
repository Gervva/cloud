output "network_id" {
  value = module.network.network_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "vm_internal_ip" {
  value = module.compute.internal_ip
}

output "vm_external_ip" {
  value = module.compute.external_ip
}

output "db_host" {
  value = module.database.db_host
}

output "bucket_name" {
  value = module.storage.bucket_name
}

output "sa_id" {
  value = module.iam.service_account_id
}

output "sa_static_access_key_id" {
  value = module.storage.sa_static_access_key_id
}

output "sa_static_secret_key" {
  value     = module.storage.sa_static_secret_key
  sensitive = true
}
