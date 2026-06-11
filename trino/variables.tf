variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "kubernetes_namespace" {
  description = "Kubernetes Namespace name"
  type        = string
}

variable "create_kubernetes_namespace" {
  description = "Should the module create the namespace"
  type        = bool
  default     = true
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    aws_caller_identity_account_id    = string
    aws_caller_identity_arn           = string
    aws_eks_cluster_endpoint          = string
    aws_partition_id                  = string
    aws_region_name                   = string
    eks_cluster_id                    = string
    eks_oidc_issuer_url               = string
    eks_oidc_provider_arn             = string
    tags                              = map(string)
    irsa_iam_role_path                = string
    irsa_iam_permissions_boundary     = string
    trino_host_name                   = string
    shared_secret                     = string
    trino_oauth2_okta_client_secret   = string
    trino_oauth2_okta_client_id       = string
    trino_oauth2_okta_issuer          = string
    trino_coordinator_affinity_key    = string
    trino_coordinator_affinity_value  = string
    trino_worker_affinity_key         = string
    trino_worker_affinity_value       = string
    alb_ssl_cert_arn                  = string
    alb_subnets                       = string
    alb_security_groups               = string
    trino_addon_catalogs              = string
    trino_service_role_arn            = string
    trino_fte_s3_path                 = string
    trino_fte_s3_region               = string
    trino_fte_retry_policy            = string
    trino_coordinator_requests_memory = string
    trino_coordinator_requests_cpu    = number
    trino_coordinator_limits_memory   = string
    trino_coordinator_limits_cpu      = number
    trino_worker_requests_memory      = string
    trino_worker_requests_cpu         = number
    trino_worker_limits_memory        = string
    trino_worker_limits_cpu           = number
    trino_query_maxmemory             = string
    trino_worker_count                = number
    trino_environment_name            = string
  })
}
