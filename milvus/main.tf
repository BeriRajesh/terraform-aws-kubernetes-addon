locals {
  name = "milvus"

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name             = local.name
    chart            = local.name
    repository       = "https://https://milvus-io.github.io/milvus-helm/"
    version          = "v4.0.16"
    namespace        = local.name
    create_namespace = true
    values = [templatefile("${path.module}/values.yaml", {
      milvus_host_name           = var.addon_context.milvus_host_name
      ssl_cert_arn               = var.addon_context.alb_ssl_cert_arn
      subnets                    = var.addon_context.alb_subnets
      security_groups            = var.addon_context.alb_security_groups
      milvus_s3_bucket_name      = var.addon_context.milvus_s3_bucket_name
      milvus_s3_bucket_root_path = var.addon_context.milvus_s3_bucket_root_path
      milvus_node_affinity_key   = var.addon_context.milvus_node_affinity_key
      milvus_node_affinity_value = var.addon_context.milvus_node_affinity_value
      enable_attu                = var.addon_context.enable_attu
      querynode_replicas         = var.addon_context.querynode_replicas
      indexnode_replicas         = var.addon_context.indexnode_replicas
      datanode_replicas          = var.addon_context.datanode_replicas
      milvus_attu_host_name      = var.addon_context.enable_attu ? var.addon_context.milvus_attu_host_name : "milvus-attu.local"
    })]
    description = "milvus Helm chart deployment configuration"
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
