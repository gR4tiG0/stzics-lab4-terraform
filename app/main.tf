resource "auth0_client" "webapp" {
  name                = var.app_name
  description         = "Managed by HCP Terraform"
  app_type            = "regular_web"
  callbacks           = ["${var.app_url}/callback"]
  allowed_logout_urls = [var.app_url]
  web_origins         = [var.app_url]
  grant_types         = ["authorization_code", "refresh_token"]
  oidc_conformant     = true

  jwt_configuration {
    alg                 = "RS256"
    lifetime_in_seconds = var.id_token_lifetime
  }
}

resource "auth0_resource_server" "api" {
  name                                            = "${var.app_name}-api"
  identifier                                      = "https://${var.app_name}/api"
  signing_alg                                     = "RS256"
  token_lifetime                                  = var.api_token_lifetime
  skip_consent_for_verifiable_first_party_clients = true
}

resource "auth0_resource_server_scopes" "api" {
  resource_server_identifier = auth0_resource_server.api.identifier

  scopes {
    name        = "read:orders"
    description = "Read orders"
  }
  scopes {
    name        = "write:orders"
    description = "Create and update orders"
  }
  scopes {
    name        = "delete:orders"
    description = "Delete orders"
  }
}

resource "auth0_role" "reader" {
  name        = "${var.app_name}-reader"
  description = "Read only access"
}

resource "auth0_role" "writer" {
  name        = "${var.app_name}-writer"
  description = "Read and write access"
}

resource "auth0_role_permissions" "reader" {
  role_id = auth0_role.reader.id

  permissions {
    name                       = "read:orders"
    resource_server_identifier = auth0_resource_server.api.identifier
  }
  depends_on = [auth0_resource_server_scopes.api]
}

resource "auth0_role_permissions" "writer" {
  role_id = auth0_role.writer.id

  dynamic "permissions" {
    for_each = ["read:orders", "write:orders"]
    content {
      name                       = permissions.value
      resource_server_identifier = auth0_resource_server.api.identifier
    }
  }
  depends_on = [auth0_resource_server_scopes.api]
}

resource "auth0_role" "manager" {
  name        = "${var.app_name}-manager"
  description = "Full access to orders"
}

resource "auth0_role_permissions" "manager" {
  role_id = auth0_role.manager.id

  dynamic "permissions" {
    for_each = ["read:orders", "write:orders", "delete:orders"]
    content {
      name                       = permissions.value
      resource_server_identifier = auth0_resource_server.api.identifier
    }
  }
  depends_on = [auth0_resource_server_scopes.api]
}
