resource "google_project_service" "artifactregistry" {
  service = "artifactregistry.googleapis.com"
  disable_on_destroy = false
}

resource "google_artifact_registry_repository" "app" {
  repository_id = "kuber-practice-app"
  location = var.region
  format        = "DOCKER"
  description = "Images and Helm charts for kuber-practice-app"

  depends_on = [google_project_service.artifactregistry]
}

resource "google_artifact_registry_repository_iam_member" "public_read" {
  repository = google_artifact_registry_repository.app.name
  location = google_artifact_registry_repository.app.location
  role       = "roles/artifactregistry.reader"
  member     = "allUsers"
}