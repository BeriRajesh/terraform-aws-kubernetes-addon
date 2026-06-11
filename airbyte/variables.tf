variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    aws_caller_identity_account_id      = string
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
    airbyte_service_acount_arn     = string
    airbyte_host_name              = string
    db_host_name                   = string
    db_name                        = string
    db_user_name                   = string
    db_user_password_secret        = string
    db_user_password_secret_key    = string
    airbyte_node_affinity_key           = string
    airbyte_node_affinity_value         = string
    alb_ssl_cert_arn               = string
    alb_subnets                          = string
    alb_security_groups                   = string
    alb_auth-idp-oidc                     = string 
    alb_auth-on-unauthenticated-request   = string 
    alb_auth-scope                        = string 
    alb_auth-type                         = string 
    alb_auth-session-cookie               = string 
    alb_auth-session-timeout              = string 
  })
}