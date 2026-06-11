variable "helm_config" {
  description = "Helm provider config for the superset."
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
    alb_ssl_cert_arn               = string
    alb_subnets                    = string
    alb_security_groups            = string
    superset_node_affinity_key     = string
    superset_node_affinity_value   = string
    superset_db_host_name          = string
    superset_db_user_name          = string
    superset_db_name               = string
    superset_db_password           = string
    superset_datasources           = string
    okta_client_id                 = string
    okta_client_secret             = string
    okta_base_url                  = string
    project_name                   = string
    auth_role_admin                = string
    auth_role_readonly             = string
    secret_key                     = string
    superset_hostname              = string
    superset_ingress_enable        = string
    superset_service_role_arn      = string
  })
}
