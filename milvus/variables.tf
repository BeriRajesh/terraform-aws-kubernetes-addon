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
    milvus_host_name               = string
    milvus_node_affinity_key       = string
    milvus_node_affinity_value     = string
    alb_ssl_cert_arn               = string
    alb_subnets                    = string
    alb_security_groups            = string
    milvus_s3_bucket_name          = string
    milvus_s3_bucket_root_path     = string
    enable_attu                    = bool
    milvus_attu_host_name          = string
    querynode_replicas             = number
    indexnode_replicas             = number
    datanode_replicas              = number
  })
}
