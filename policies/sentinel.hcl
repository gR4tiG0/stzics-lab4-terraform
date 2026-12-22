policy "auth0-tokens" {
  source            = "./auth0-tokens.sentinel"
  enforcement_level = "hard-mandatory"
}

policy "naming" {
  source            = "./naming.sentinel"
  enforcement_level = "advisory"
}
