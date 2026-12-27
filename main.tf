terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
  }
}

provider "google" {
    region = "us-central1"
    project = "gen-lang-client-0873119773"
}

resource "google_storage_bucket" "aj-demo" {
  name          = "aj-demo2"
  location      = "US"
  force_destroy = true

  public_access_prevention = "enforced"
}