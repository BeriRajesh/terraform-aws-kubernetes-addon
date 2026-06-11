locals {
  name = "airflow"

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name             = local.name
    chart            = local.name
    repository       = "https://airflow.apache.org"
    version          = "1.9.0"
    namespace        = local.name
    create_namespace = true
    values           = sensitive([templatefile("${path.module}/values.yaml", {
      airflow_host_name = var.addon_context.airflow_host_name
      ssl_cert_arn     = var.addon_context.alb_ssl_cert_arn
      subnets          = var.addon_context.alb_subnets
      security_groups  = var.addon_context.alb_security_groups
      gitsync_repo     = var.addon_context.gitsync_repo
      gitsync_branch   = var.addon_context.gitsync_branch
      dags_subpath     = var.addon_context.dags_subpath
      airflow_node_affinity_key     = var.addon_context.airflow_node_affinity_key
      airflow_node_affinity_value   = var.addon_context.airflow_node_affinity_value
    })])
    description      = "Apache Airflow v2 Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Apache Airflow Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
}
