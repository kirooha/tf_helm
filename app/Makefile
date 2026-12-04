sqlc:
	sqlc generate

docker:
	docker buildx build --platform linux/amd64 -t europe-west1-docker.pkg.dev/my-new-project-467616/kuber-practice-app/kuber_practice_app:latest .
	docker push europe-west1-docker.pkg.dev/my-new-project-467616/kuber-practice-app/kuber_practice_app:latest
	docker buildx build --platform linux/amd64 -f Dockerfile.redis -t europe-west1-docker.pkg.dev/my-new-project-467616/kuber-practice-app/kuber_practice_app_redis:latest .
	docker push europe-west1-docker.pkg.dev/my-new-project-467616/kuber-practice-app/kuber_practice_app_redis:latest
