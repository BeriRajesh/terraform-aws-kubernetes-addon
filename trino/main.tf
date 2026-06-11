locals {
  name = try(length(var.kubernetes_namespace) > 0 ? var.kubernetes_namespace : "trino")

  # https://artifacthub.io/packages/helm/trino/trino?modal=install
  default_helm_config = {
    name             = "trino"
    chart            = "trino"
    repository       = "https://trinodb.github.io/charts/"
    version          = "0.20.0"
    namespace        = var.kubernetes_namespace
    create_namespace = false
    values = [templatefile("${path.module}/values.yaml", {
      trino_host_name                   = var.addon_context.trino_host_name
      ssl_cert_arn                      = var.addon_context.alb_ssl_cert_arn
      subnets                           = var.addon_context.alb_subnets
      security_groups                   = var.addon_context.alb_security_groups
      trino_oauth2_okta_issuer          = var.addon_context.trino_oauth2_okta_issuer
      trino_oauth2_okta_client_id       = var.addon_context.trino_oauth2_okta_client_id
      trino_oauth2_okta_client_secret   = var.addon_context.trino_oauth2_okta_client_secret
      shared_secret                     = var.addon_context.shared_secret
      trino_coordinator_affinity_key    = var.addon_context.trino_coordinator_affinity_key
      trino_coordinator_affinity_value  = var.addon_context.trino_coordinator_affinity_value
      trino_worker_affinity_key         = var.addon_context.trino_worker_affinity_key
      trino_worker_affinity_value       = var.addon_context.trino_worker_affinity_value
      trino_addon_catalogs              = var.addon_context.trino_addon_catalogs
      trino_service_role_arn            = var.addon_context.trino_service_role_arn
      trino_fte_s3_path                 = var.addon_context.trino_fte_s3_path
      trino_fte_s3_region               = var.addon_context.trino_fte_s3_region
      trino_fte_retry_policy            = var.addon_context.trino_fte_retry_policy
      trino_coordinator_requests_memory = var.addon_context.trino_coordinator_requests_memory
      trino_coordinator_requests_cpu    = var.addon_context.trino_coordinator_requests_cpu
      trino_coordinator_limits_memory   = var.addon_context.trino_coordinator_limits_memory
      trino_coordinator_limits_cpu      = var.addon_context.trino_coordinator_limits_cpu
      trino_worker_requests_memory      = var.addon_context.trino_worker_requests_memory
      trino_worker_requests_cpu         = var.addon_context.trino_worker_requests_cpu
      trino_worker_limits_memory        = var.addon_context.trino_worker_limits_memory
      trino_worker_limits_cpu           = var.addon_context.trino_worker_limits_cpu
      trino_query_maxmemory             = var.addon_context.trino_query_maxmemory
      trino_worker_count                = var.addon_context.trino_worker_count
      trino_environment_name            = var.addon_context.trino_environment_name
    })]
    description = "trino Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Trino Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context

  depends_on = [
    resource.kubernetes_namespace_v1.this
  ]
}

resource "kubernetes_namespace_v1" "this" {
  count = var.create_kubernetes_namespace && var.kubernetes_namespace != "kube-system" ? 1 : 0
  metadata {
    name = local.name
  }

  timeouts {
    delete = "15m"
  }

  lifecycle {
    ignore_changes = [
      metadata[0].labels,
      metadata[0].annotations,
    ]
  }
}
