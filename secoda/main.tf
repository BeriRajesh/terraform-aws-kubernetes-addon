locals {
  name = "secoda"

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name             = "secoda"
    chart            = local.name
    repository       = ".terraform/modules/kubernetes_addons/secoda/helm/charts/"
    namespace        = "secoda"
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml", {
      api_requests_cpu         = var.addon_context.api_requests_cpu
      api_requests_memory      = var.addon_context.api_requests_memory
      api_limits_cpu           = var.addon_context.api_limits_cpu
      api_limits_memory        = var.addon_context.api_limits_memory
      frontend_requests_cpu    = var.addon_context.frontend_requests_cpu
      frontend_requests_memory = var.addon_context.frontend_requests_memory
      frontend_limits_cpu      = var.addon_context.frontend_limits_cpu
      frontend_limits_memory   = var.addon_context.frontend_limits_memory
      secoda_affinity_key      = var.addon_context.secoda_affinity_key
      secoda_affinity_value    = var.addon_context.secoda_affinity_value
    })])
    description = "Secoda helm configuration"
  }
  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# secoda
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
}
