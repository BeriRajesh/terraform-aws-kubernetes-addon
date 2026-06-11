variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    aws_caller_identity_account_id                 = string
    aws_caller_identity_arn                        = string
    aws_eks_cluster_endpoint                       = string
    aws_partition_id                               = string
    aws_region_name                                = string
    eks_cluster_id                                 = string
    eks_oidc_issuer_url                            = string
    eks_oidc_provider_arn                          = string
    tags                                           = map(string)
    irsa_iam_role_path                             = string
    irsa_iam_permissions_boundary                  = string
    airbyte_service_acount_arn                     = string
    db_host_name                                   = string
    db_name                                        = string
    db_user_name                                   = string
    airbyte_node_affinity_key                      = string
    airbyte_node_affinity_value                    = string
    auth_admin_username                            = string
    auth_admin_password                            = string
    airbyte_host_name                              = string
    airbyte_initial_user_first_name                = string
    airbyte_initial_user_last_name                 = string
    airbyte_auth_type                              = string
    airbyte_auth_domain                            = string
    airbyte_okta_login_app_name                    = string
    s3_storage_path                                = string
    region                                         = string
    s3_auth_type                                   = string
    airbyte_bootloader_memory                      = string
    airbyte_bootloader_cpu                         = string
    airbyte_connector_builder_server_replica_count = string
    airbyte_connector_builder_server_cpu           = string
    airbyte_connector_builder_server_memory        = string
    airbyte_cron_replica_count                     = string
    airbyte_cron_cpu                               = string
    airbyte_cron_memory                            = string
    airbyte_pod_sweeper_cpu                        = string
    airbyte_pod_sweeper_memory                     = string
    airbyte_server_replica_count                   = string
    airbyte_server_cpu                             = string
    airbyte_server_memory                          = string
    airbyte_temporal_replica_count                 = string
    airbyte_temporal_replica_memory                = string
    airbyte_temporal_replica_cpu                   = string
    airbyte_webapp_replica_count                   = string
    airbyte_webapp_cpu                             = string
    airbyte_webapp_memory                          = string
    airbyte_worker_replica_count                   = string
    airbyte_worker_cpu                             = string
    airbyte_worker_memory                          = string
    airbyte_workload_launcher_replica_count        = string
    airbyte_workload_launcher_cpu                  = string
    airbyte_workload_launcher_memory               = string
    airbyte_keycloak_reset                         = string
  })
}
