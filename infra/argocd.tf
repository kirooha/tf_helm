resource "helm_release" "argocd" {
  name = "argocd"
  namespace = "argocd"
  create_namespace = true

  repository = "https://argoproj.github.io/argo-helm"
  chart = "argo-cd"
  version = "7.7.0"

  values = [yamlencode({
    dex = { enabled = false }
    notifications = { enabled = false }
    applicationSet = { replicas = 0 }
  })]
}

resource "helm_release" "argocd_apps" {
  name  = "argocd-apps"
  namespace = "argocd"

  repository = "https://argoproj.github.io/argo-helm"
  chart = "argocd-apps"
  version = "2.0.2"

  values = [yamlencode({
    applications = {
      root = {
        namespace = "argocd"
        project = "default"
        source = {
          repoURL = "https://github.com/kirooha/tf_helm.git"
          targetRevision = "main"
          path = "deploy/envs/${var.env}"
          directory = { recurse = true }
        }
        destination = {
          server = "https://kubernetes.default.svc"
          namespace = "argocd"
        }
        syncPolicy = {
          automated = { prune = true, selfHeal = true }
        }
      }
    }
  })]

  depends_on = [helm_release.argocd, helm_release.external_secrets]
}