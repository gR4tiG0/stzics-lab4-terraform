output "client_id" {
  value = auth0_client.webapp.client_id
}

output "api_identifier" {
  value = auth0_resource_server.api.identifier
}

output "roles" {
  value = [auth0_role.reader.name, auth0_role.writer.name]
}
