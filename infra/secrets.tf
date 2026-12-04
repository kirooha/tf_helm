resource "google_project_service" "secretmanager" {
  service = "secretmanager.googleapis.com"
  disable_on_destroy = false
}

locals {
  secret_names = {
    postgres_host = "cloudsql-${var.db_instance_name}-private-host"
    postgres_password = "cloudsql-${var.db_instance_name}-${var.db_user}-password"
    redis_host = "memorystore-${var.redis_name}-host"
    redis_auth = "memorystore-${var.redis_name}-auth"
    api_key = "kuber-practice-app-api-key"
  }

  secret_values = {
    postgres_host = google_sql_database_instance.postgres.private_ip_address
    postgres_password = random_password.db.result
    redis_host = "${google_redis_instance.redis.host}:${google_redis_instance.redis.port}"
    redis_auth = google_redis_instance.redis.auth_string
    api_key = var.api_key
  }
}

resource "google_secret_manager_secret" "published" {
  for_each = local.secret_names
  secret_id = each.value

  replication {
    auto {}
  }

  depends_on = [google_project_service.secretmanager]
}

resource "google_secret_manager_secret_version" "published" {
  for_each = local.secret_names
  secret = google_secret_manager_secret.published[each.key].id
  secret_data = local.secret_values[each.key]
}