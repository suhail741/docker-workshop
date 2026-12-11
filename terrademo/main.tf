terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
  }
}

provider "google" {
  project = "project-c25ce484-e235-4acc-a53"
  region  = "europe-west2"
}



resource "google_storage_bucket" "demo-bucket" {
  name          = "project-c25ce484-e235-4acc-a53-terra-bucket"
  location      = "europe-west2"
  force_destroy = true

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"


  lifecycle_rule {
    condition {
      age = 1
    }
    action {
      type = "AbortIncompleteMultipartUpload"
    }
  }
}
