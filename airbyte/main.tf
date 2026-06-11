locals {
  name = "airbyte"

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name             = local.name
    chart            = local.name
    repository       = "https://airbytehq.github.io/helm-charts"
    version          = "0.48.2"
    namespace        = local.name
    create_namespace = true
    values           = [templatefile("${path.module}/values.yaml", {
      airbyte_service_acount_arn  = var.addon_context.airbyte_service_acount_arn
      airbyte_host_name = var.addon_context.airbyte_host_name
      db_host_name = var.addon_context.db_host_name
      db_user_name = var.addon_context.db_user_name
      db_user_password_secret = var.addon_context.db_user_password_secret
      db_user_password_secret_key = var.addon_context.db_user_password_secret_key
      db_name          = var.addon_context.db_name
      ssl_cert_arn     = var.addon_context.alb_ssl_cert_arn
      subnets          = var.addon_context.alb_subnets
      security_groups  = var.addon_context.alb_security_groups
      alb_auth-idp-oidc                     = var.addon_context.alb_auth-idp-oidc
      alb_auth-on-unauthenticated-request   = var.addon_context.alb_auth-on-unauthenticated-request
      alb_auth-scope                        = var.addon_context.alb_auth-scope 
      alb_auth-type                         = var.addon_context.alb_auth-type  
      alb_auth-session-cookie               = var.addon_context.alb_auth-session-cookie 
      alb_auth-session-timeout              = var.addon_context.alb_auth-session-timeout
      airbyte_node_affinity_key           = var.addon_context.airbyte_node_affinity_key 
      airbyte_node_affinity_value         = var.addon_context.airbyte_node_affinity_value
    })]
    description      = "Apache Airbyte Helm chart deployment configuration"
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
