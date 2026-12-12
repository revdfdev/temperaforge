terraform {
  backend "s3" {
    bucket = "terraform-state"
    key    = "example-app/staging.tfstate"
    region = "us-east-1" # ignored by MinIO, required by the backend

    endpoints = {
      s3 = "https://s3.example.invalid"
    }
    use_path_style              = true
    use_lockfile                = true
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_s3_checksum            = true
  }
}
