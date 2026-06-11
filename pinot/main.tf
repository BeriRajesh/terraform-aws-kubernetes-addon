locals {
  name = "pinot"

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name       = "apache-pinot"
    chart      = local.name
    repository = ".terraform/modules/kubernetes_addons/pinot/pinot/helm/"
    #version          = "14.3.4"
    namespace        = "pinot"
    create_namespace = true
    values = sensitive([templatefile("${path.module}/values.yaml", {
      pinot_host_name                      = var.addon_context.pinot_host_name
      pinot_broker_host_name               = var.addon_context.pinot_broker_host_name
      ssl_cert_arn                         = var.addon_context.alb_ssl_cert_arn
      subnets                              = var.addon_context.alb_subnets
      security_groups                      = var.addon_context.alb_security_groups
      pinot_cluster_name                   = var.addon_context.pinot_cluster_name
      pinot_s3_bucket_uri                  = var.addon_context.pinot_s3_bucket_uri
      pinot_s3_bucket_region               = var.addon_context.pinot_s3_bucket_region
      pinot_server_size                    = var.addon_context.pinot_server_size
      pinot_controller_size                = var.addon_context.pinot_controller_size
      pinot_node_affinity_key              = var.addon_context.pinot_node_affinity_key
      pinot_access_token                   = var.addon_context.pinot_access_token
      aws_access_key                       = var.addon_context.aws_access_key
      aws_secret_key                       = var.addon_context.aws_secret_key
      broker_replicas                      = var.addon_context.broker_replicas
      zookeeper_replicas                   = var.addon_context.zookeeper_replicas
      controller_replicas                  = var.addon_context.controller_replicas
      server_replicas                      = var.addon_context.server_replicas
      pinot_controller_node_affinity_value = var.addon_context.pinot_controller_node_affinity_value
      pinot_broker_node_affinity_value     = var.addon_context.pinot_broker_node_affinity_value
      pinot_server_node_affinity_value     = var.addon_context.pinot_server_node_affinity_value
      pinot_zookeeper_node_affinity_value  = var.addon_context.pinot_zookeeper_node_affinity_value
      controller_requests_cpu              = var.addon_context.controller_requests_cpu
      controller_requests_memory           = var.addon_context.controller_requests_memory
      controller_limits_cpu                = var.addon_context.controller_limits_cpu
      controller_limits_memory             = var.addon_context.controller_limits_memory
      broker_requests_cpu                  = var.addon_context.broker_requests_cpu
      broker_requests_memory               = var.addon_context.broker_requests_memory
      broker_limits_cpu                    = var.addon_context.broker_limits_cpu
      broker_limits_memory                 = var.addon_context.broker_limits_memory
      server_requests_cpu                  = var.addon_context.server_requests_cpu
      server_requests_memory               = var.addon_context.server_requests_memory
      server_limits_cpu                    = var.addon_context.server_limits_cpu
      server_limits_memory                 = var.addon_context.server_limits_memory
      zookeeper_requests_cpu               = var.addon_context.zookeeper_requests_cpu
      zookeeper_requests_memory            = var.addon_context.zookeeper_requests_memory
      zookeeper_limits_cpu                 = var.addon_context.zookeeper_limits_cpu
      zookeeper_limits_memory              = var.addon_context.zookeeper_limits_memory
      broker_alb_name                      = var.addon_context.broker_alb_name
      controller_alb_name                  = var.addon_context.controller_alb_name
    })])
    description = "Apache Pinot Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Apache Airflow Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
}
