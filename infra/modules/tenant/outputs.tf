output "idm_tenant_default_userdb_id" {
  description = "ID of the default DB connection"
  value       = module.idm_user_database.idm_userdb_id
}
