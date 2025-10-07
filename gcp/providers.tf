terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.5.0"
    }
  }
}

provider "google" {
  project = "fundamentals-iac"
  region  = "us-central1"
}
