variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    aws_caller_identity_account_id = string
    aws_caller_identity_arn        = string
    aws_eks_cluster_endpoint       = string
    aws_partition_id               = string
    aws_region_name                = string
    eks_cluster_id                 = string
    eks_oidc_issuer_url            = string
    eks_oidc_provider_arn          = string
    tags                           = map(string)
    irsa_iam_role_path             = string
    irsa_iam_permissions_boundary  = string

    image_pull_secrets         = string
    shared_secret              = string
    starburst_host_name        = string
    starburst_environment_name = string
    tls_key_store              = string

    alb_ssl_cert_arn    = string
    alb_subnets         = string
    alb_security_groups = string
    alb_name            = string

    starburst_service_db_url           = string
    starburst_resource_group_db_url    = string
    starburst_service_db_user          = string
    starburst_service_db_user_password = string

    starburst_insights_jdbc_url           = string
    starburst_insights_jdbc_user          = string
    starburst_insights_jdbc_user_password = string

    starburst_service_user          = string
    starburst_service_user_password = string

    starburst_data_product_user     = string
    starburst_data_product_password = string

    starburst_oauth2_okta_issuer           = string
    starburst_oauth2_okta_client_id        = string
    starburst_oauth2_okta_client_secret    = string
    starburst_oauth2_okta_public_client_id = string
    starburst_acl_authorized_groups        = string

    starburst_addon_catalogs      = string
    starburst_addon_service_users = string

    starburst_coordinator_requests_memory = string
    starburst_coordinator_requests_cpu    = number
    starburst_coordinator_limits_memory   = string
    starburst_coordinator_limits_cpu      = number

    starburst_worker_requests_memory = string
    starburst_worker_requests_cpu    = number
    starburst_worker_limits_memory   = string
    starburst_worker_limits_cpu      = number
    starburst_nodememoryheadroom     = string

    starburst_fte_s3_path      = string
    starburst_fte_s3_region    = string
    starburst_fte_retry_policy = string

    worker_autoscaling_enable                    = string
    worker_autoscaling_min_replicas              = number
    worker_autoscaling_max_replicas              = number
    worker_autoscaling_idle_replicas             = number
    worker_autoscaling_queued_queries_per_worker = number

    keda_scaler_enable = string

    starburst_node_affinity_key               = string
    starburst_node_affinity_coordinator_value = string
    starburst_node_affinity_worker_value      = string

    starburst_namespace = string
    starburst_sa_name   = string

    aws_license_verifier_enable = string
  })
}
