terraform {
  required_providers {
    harness = {
      source = "harness/harness"
    }
  }
}

resource "harness_platform_connector_github" "github_test" {
  identifier  = "github_connector_harness"
  name        = "GitHub Connector Created via TF"
  description = "Testing connection from Harness to GitHub"
  url         = "https://github.com/${var.github_username}"
  connection_type = "Account"
  
  credentials {
    http {
      username     = var.github_username
      # This refers to the secret you created in the Harness UI in Step 1
      token_ref    = "account.github_pat" 
    }
  }

  validation_repo = var.github_repo_name
}
