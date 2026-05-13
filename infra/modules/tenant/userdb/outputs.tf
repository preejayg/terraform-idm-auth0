output "idm_userdb_id" {
  description = "ID of the user data base veing created"
  value       = auth0_connection.idm_user_database.id
}

output "idm_userdb_name" {
  description = "Name of the user data base veing created"
  value       = auth0_connection.idm_user_database.name
}
