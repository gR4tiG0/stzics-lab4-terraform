resource "auth0_client" "legacy" {
  name            = "${var.app_name}-portal"
  app_type        = "regular_web"
  callbacks       = ["${var.app_url}/portal/callback"]
  grant_types     = ["authorization_code", "refresh_token"]
  oidc_conformant = true

  jwt_configuration {
    alg                 = "RS256"
    lifetime_in_seconds = 3600
  }
}
