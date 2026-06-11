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
    aws_caller_identity_account_id  = string
    aws_caller_identity_arn         = string
    aws_eks_cluster_endpoint        = string
    aws_partition_id                = string
    aws_region_name                 = string
    eks_cluster_id                  = string
    eks_oidc_issuer_url             = string
    eks_oidc_provider_arn           = string
    tags                            = map(string)
    irsa_iam_role_path              = string
    irsa_iam_permissions_boundary   = string
    airflow_host_name               = string
    gitsync_dags_repo               = string
    gitsync_dags_branch             = string
    gitsync_plugins_repo            = string
    gitsync_plugins_branch          = string
    dags_path                       = string
    airflow_node_affinity_key       = string
    airflow_node_affinity_value     = string
    dags_repo_identifier            = string
    plugins_path                    = string
    plugins_repo_identifier         = string
    airflow_db_host_name            = string
    airflow_db_user_name            = string
    airflow_db_name                 = string
    airflow_service_acount_arn      = string
    airflow_web_cpu                 = string
    airflow_web_memory              = string
    airflow_web_replica_count       = string
    airflow_scheduler_cpu           = string
    airflow_scheduler_memory        = string
    airflow_scheduler_replica_count = string
    airflow_worker_cpu              = string
    airflow_worker_memory           = string
    airflow_worker_replica_count    = string
    airflow_redis_cpu               = string
    airflow_redis_memory            = string
    airflow_tg_arn                  = string
  })
}
