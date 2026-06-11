variable "helm_config" {
  description = "Helm provider config for the Apache Ranger."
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

    image_pull_secrets = string
    ranger_host_name   = string

    alb_ssl_cert_arn    = string
    alb_subnets         = string
    alb_security_groups = string
    alb_name            = string

    ranger_admin_requests_memory = string
    ranger_admin_requests_cpu    = number
    ranger_admin_limits_memory   = string
    ranger_admin_limits_cpu      = number

    ranger_usersync_requests_memory = string
    ranger_usersync_requests_cpu    = number
    ranger_usersync_limits_memory   = string
    ranger_usersync_limits_cpu      = number

    ranger_starburst_service = string
    ranger_usersync_enable   = string
    ranger_ingress_type      = string
    ranger_admin_password    = string
    ranger_tagsync_password  = string
    ranger_usersync_password = string
    ranger_keyadmin_password = string

    ranger_db_host_name     = string
    ranger_db_name          = string
    ranger_db_user_name     = string
    ranger_db_password      = string
    ranger_root_user_name   = string
    ranger_root_db_password = string
    ranger_datasources      = string

    ranger_node_affinity_key   = string
    ranger_node_affinity_value = string
    ranger_namespace           = string
  })
}
