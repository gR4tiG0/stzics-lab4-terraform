resource "auth0_client" "legacy" {
  name        = "legacy-portal"
  app_type    = "regular_web"
  callbacks   = ["${var.app_url}/legacy/callback"]
  grant_types = ["password", "refresh_token"]

  jwt_configuration {
    alg                 = "HS256"
    lifetime_in_seconds = 36000
  }
}
