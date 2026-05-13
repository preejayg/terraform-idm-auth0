output "idm_oidc_conn_id" {
  description = "ID of the OIDC connection"
  value       = auth0_connection.idm_oidc_connection.id
}
