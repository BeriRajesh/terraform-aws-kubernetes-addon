locals {
  name = "grafana"

  # https://github.com/grafana/helm-charts/blob/main/charts/grafana/Chart.yaml
  default_helm_config = {
    name        = local.name
    chart       = local.name
    repository  = "https://grafana.github.io/helm-charts"
    version     = "6.57.2"
    namespace   = local.name
    values      = local.default_helm_values
    description = "Grafana Helm Chart deployment configuration"
  }

  helm_config = merge(
    local.default_helm_config,
    var.helm_config
  )

  default_helm_values = sensitive([templatefile("${path.module}/values.yaml", {
    grafana_host_name = var.addon_context.grafana_host_name
    ssl_cert_arn     = var.addon_context.alb_ssl_cert_arn
    subnets          = var.addon_context.alb_subnets
    security_groups  = var.addon_context.alb_security_groups
    database_host    = var.addon_context.rds_database_host
    database_username= var.addon_context.rds_database_username
    database_password= var.addon_context.rds_database_password
    smtp_host        = var.addon_context.smtp_host_name
    smtp_user        = var.addon_context.smtp_user_name
    smtp_password    = var.addon_context.smtp_user_password
    smtp_email       = var.addon_context.smtp_email
    admin_user       = var.addon_context.grafana_admin_username
    admin_password   = var.addon_context.grafana_admin_password
    okta_client_id   = var.addon_context.grafana_oauth2_okta_client_id
    okta_client_secret   = var.addon_context.grafana_oauth2_okta_client_secret
    datasources      = var.addon_context.grafana_datasources
    database_name    = var.addon_context.database_name
    root_url         = var.addon_context.root_url
    operating_system = "linux"
    region           = var.addon_context.aws_region_name
  })])

  set_values = [
    {
      name  = "serviceAccount.name"
      value = local.name
    },
    {
      name  = "serviceAccount.create"
      value = false
    }
  ]

  irsa_config = {
    kubernetes_namespace                = local.helm_config["namespace"]
    kubernetes_service_account          = try(var.helm_config.service_account, local.name)
    create_kubernetes_namespace         = try(local.helm_config.create_namespace, true)
    create_kubernetes_service_account   = true
    create_service_account_secret_token = try(local.helm_config["create_service_account_secret_token"], false)
    irsa_iam_policies                   = concat([aws_iam_policy.grafana.arn], var.irsa_policies)
  }

  argocd_gitops_config = {
    enable             = true
    serviceAccountName = local.name
  }
}
