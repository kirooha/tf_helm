resource "google_container_cluster" "gke" {
  name = var.cluster_name
  location = var.zone

  remove_default_node_pool = true
  initial_node_count = 1

  deletion_protection = false

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
}

resource "google_container_node_pool" "primary" {
  name = "primary-node-pool"
  cluster = google_container_cluster.gke.name
  location = var.zone
  node_count = 1

  node_config {
    machine_type = "e2-medium"

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]

    workload_metadata_config {
      mode = "GKE_METADATA"
    }
  }
}
