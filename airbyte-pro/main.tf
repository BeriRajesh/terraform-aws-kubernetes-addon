locals {
  name       = "airbyte-pro"
  chart      = "airbyte"
  repository = "https://airbytehq.github.io/helm-charts"
  version    = "0.399.0"
  # https://github.com/airbytehq/airbyte-platform/blob/main/charts/airbyte/Chart.yaml
  default_helm_config = {
    name             = local.name
    chart            = local.chart
    repository       = local.repository
    version          = local.version
    namespace        = local.name
    create_namespace = true
    values = sensitive([templatefile("${path.module}/values.yaml", {
      airbyte_service_acount_arn                     = var.addon_context.airbyte_service_acount_arn
      db_host_name                                   = var.addon_context.db_host_name
      db_user_name                                   = var.addon_context.db_user_name
      db_name                                        = var.addon_context.db_name
      auth_admin_username                            = var.addon_context.auth_admin_username
      auth_admin_password                            = var.addon_context.auth_admin_password
      airbyte_node_affinity_key                      = var.addon_context.airbyte_node_affinity_key
      airbyte_node_affinity_value                    = var.addon_context.airbyte_node_affinity_value
      airbyte_host_name                              = var.addon_context.airbyte_host_name
      airbyte_initial_user_first_name                = var.addon_context.airbyte_initial_user_first_name
      airbyte_initial_user_last_name                 = var.addon_context.airbyte_initial_user_last_name
      airbyte_auth_type                              = var.addon_context.airbyte_auth_type
      airbyte_auth_domain                            = var.addon_context.airbyte_auth_domain
      airbyte_okta_login_app_name                    = var.addon_context.airbyte_okta_login_app_name
      s3_storage_path                                = var.addon_context.s3_storage_path
      region                                         = var.addon_context.region
      s3_auth_type                                   = var.addon_context.s3_auth_type
      airbyte_bootloader_memory                      = var.addon_context.airbyte_bootloader_memory
      airbyte_bootloader_cpu                         = var.addon_context.airbyte_bootloader_cpu
      airbyte_connector_builder_server_replica_count = var.addon_context.airbyte_connector_builder_server_replica_count
      airbyte_connector_builder_server_cpu           = var.addon_context.airbyte_connector_builder_server_cpu
      airbyte_connector_builder_server_memory        = var.addon_context.airbyte_connector_builder_server_memory
      airbyte_cron_replica_count                     = var.addon_context.airbyte_cron_replica_count
      airbyte_cron_cpu                               = var.addon_context.airbyte_cron_cpu
      airbyte_cron_memory                            = var.addon_context.airbyte_cron_memory
      airbyte_pod_sweeper_cpu                        = var.addon_context.airbyte_pod_sweeper_cpu
      airbyte_pod_sweeper_memory                     = var.addon_context.airbyte_pod_sweeper_memory
      airbyte_server_replica_count                   = var.addon_context.airbyte_server_replica_count
      airbyte_server_cpu                             = var.addon_context.airbyte_server_cpu
      airbyte_server_memory                          = var.addon_context.airbyte_server_memory
      airbyte_temporal_replica_count                 = var.addon_context.airbyte_temporal_replica_count
      airbyte_temporal_replica_memory                = var.addon_context.airbyte_temporal_replica_memory
      airbyte_temporal_replica_cpu                   = var.addon_context.airbyte_temporal_replica_cpu
      airbyte_webapp_replica_count                   = var.addon_context.airbyte_webapp_replica_count
      airbyte_webapp_cpu                             = var.addon_context.airbyte_webapp_cpu
      airbyte_webapp_memory                          = var.addon_context.airbyte_webapp_memory
      airbyte_worker_replica_count                   = var.addon_context.airbyte_worker_replica_count
      airbyte_worker_cpu                             = var.addon_context.airbyte_worker_cpu
      airbyte_worker_memory                          = var.addon_context.airbyte_worker_memory
      airbyte_workload_launcher_replica_count        = var.addon_context.airbyte_workload_launcher_replica_count
      airbyte_workload_launcher_cpu                  = var.addon_context.airbyte_workload_launcher_cpu
      airbyte_workload_launcher_memory               = var.addon_context.airbyte_workload_launcher_memory
      airbyte_keycloak_reset                         = var.addon_context.airbyte_keycloak_reset
    })])
    description = "Apache Airbyte Helm chart deployment configuration"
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
