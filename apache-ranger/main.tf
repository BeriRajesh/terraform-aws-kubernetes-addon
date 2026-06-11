locals {
  name = "apache-ranger"

  default_helm_config = {
    name  = local.name
    chart = ".terraform/modules/kubernetes_addons/apache-ranger/starburst-ranger"
    # version          = "2.4.0-e.2"
    namespace        = var.addon_context.ranger_namespace
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml",
      {
        image_pull_secrets = var.addon_context.image_pull_secrets
        ranger_host_name   = var.addon_context.ranger_host_name

        alb_ssl_cert_arn    = var.addon_context.alb_ssl_cert_arn
        alb_subnets         = var.addon_context.alb_subnets
        alb_security_groups = var.addon_context.alb_security_groups
        alb_name            = var.addon_context.alb_name

        ranger_starburst_service = var.addon_context.ranger_starburst_service
        ranger_usersync_enable   = var.addon_context.ranger_usersync_enable
        ranger_ingress_type      = var.addon_context.ranger_ingress_type
        ranger_admin_password    = var.addon_context.ranger_admin_password
        ranger_tagsync_password  = var.addon_context.ranger_tagsync_password
        ranger_usersync_password = var.addon_context.ranger_usersync_password
        ranger_keyadmin_password = var.addon_context.ranger_keyadmin_password

        ranger_db_host_name     = var.addon_context.ranger_db_host_name
        ranger_db_name          = var.addon_context.ranger_db_name
        ranger_db_user_name     = var.addon_context.ranger_db_user_name
        ranger_db_password      = var.addon_context.ranger_db_password
        ranger_root_user_name   = var.addon_context.ranger_root_user_name
        ranger_root_db_password = var.addon_context.ranger_root_db_password
        ranger_datasources      = var.addon_context.ranger_datasources

        ranger_admin_requests_memory = var.addon_context.ranger_admin_requests_memory
        ranger_admin_requests_cpu    = var.addon_context.ranger_admin_requests_cpu
        ranger_admin_limits_memory   = var.addon_context.ranger_admin_limits_memory
        ranger_admin_limits_cpu      = var.addon_context.ranger_admin_limits_cpu

        ranger_usersync_requests_memory = var.addon_context.ranger_usersync_requests_memory
        ranger_usersync_requests_cpu    = var.addon_context.ranger_usersync_requests_cpu
        ranger_usersync_limits_memory   = var.addon_context.ranger_usersync_limits_memory
        ranger_usersync_limits_cpu      = var.addon_context.ranger_usersync_limits_cpu

        ranger_node_affinity_key   = var.addon_context.ranger_node_affinity_key
        ranger_node_affinity_value = var.addon_context.ranger_node_affinity_value

      })
    ])
    description = "Apache Ranger Helm chart deployment configuration"
  }
  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Apache-Ranger Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
}
