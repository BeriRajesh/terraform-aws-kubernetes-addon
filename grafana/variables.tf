variable "helm_config" {
  description = "Helm provider config for Grafana."
  type        = any
  default     = {}
}

variable "manage_via_gitops" {
  description = "Determines if the add-on should be managed via GitOps."
  type        = bool
  default     = false
}

variable "irsa_policies" {
  description = "Additional IAM policies for a IAM role for service accounts"
  type        = list(string)
  default     = []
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
    rds_database_host              = string
    rds_database_username          = string
    rds_database_password          = string
    alb_ssl_cert_arn               = string
    alb_subnets                    = string
    alb_security_groups            = string
    grafana_host_name              = string
    smtp_host_name                 = string
    smtp_user_name                 = string
    smtp_user_password             = string
    grafana_admin_username         = string
    grafana_admin_password         = string
    smtp_email                     = string
    grafana_oauth2_okta_client_id  = string
    grafana_oauth2_okta_client_secret = string
    grafana_datasources            = string
    grafana_cross_account_role     = string
    database_name                  = string
    root_url                       = string
  })
}

