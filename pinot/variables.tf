variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    aws_caller_identity_account_id       = string
    aws_caller_identity_arn              = string
    aws_eks_cluster_endpoint             = string
    aws_partition_id                     = string
    aws_region_name                      = string
    eks_cluster_id                       = string
    eks_oidc_issuer_url                  = string
    eks_oidc_provider_arn                = string
    tags                                 = map(string)
    irsa_iam_role_path                   = string
    irsa_iam_permissions_boundary        = string
    alb_ssl_cert_arn                     = string
    alb_subnets                          = string
    alb_security_groups                  = string
    pinot_host_name                      = string
    pinot_broker_host_name               = string
    pinot_node_affinity_key              = string
    pinot_cluster_name                   = string
    pinot_s3_bucket_uri                  = string
    pinot_s3_bucket_region               = string
    pinot_server_size                    = string
    pinot_controller_size                = string
    pinot_access_token                   = string
    aws_access_key                       = string
    aws_secret_key                       = string
    broker_replicas                      = number
    zookeeper_replicas                   = number
    controller_replicas                  = number
    server_replicas                      = number
    pinot_controller_node_affinity_value = string
    pinot_broker_node_affinity_value     = string
    pinot_server_node_affinity_value     = string
    pinot_zookeeper_node_affinity_value  = string
    controller_requests_cpu              = string
    controller_requests_memory           = string
    controller_limits_cpu                = string
    controller_limits_memory             = string
    broker_requests_cpu                  = string
    broker_requests_memory               = string
    broker_limits_cpu                    = string
    broker_limits_memory                 = string
    server_requests_cpu                  = string
    server_requests_memory               = string
    server_limits_cpu                    = string
    server_limits_memory                 = string
    zookeeper_requests_cpu               = string
    zookeeper_requests_memory            = string
    zookeeper_limits_cpu                 = string
    zookeeper_limits_memory              = string
    broker_alb_name                      = string
    controller_alb_name                  = string
  })
}
