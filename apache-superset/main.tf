locals {
  name                = try(length(var.kubernetes_namespace) > 0 ? var.kubernetes_namespace : "apache-superset")
  aws_central_account = "455714965806" # ann37shared-svc Central account

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name             = local.name
    chart            = "superset"
    repository       = "http://apache.github.io/superset/"
    version          = "0.14.0"
    namespace        = var.kubernetes_namespace
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml", {
      alb_ssl_cert_arn             = var.addon_context.alb_ssl_cert_arn
      alb_subnets                  = var.addon_context.alb_subnets
      alb_security_groups          = var.addon_context.alb_security_groups
      aws_region_name              = var.addon_context.aws_region_name
      superset_node_affinity_key   = var.addon_context.superset_node_affinity_key
      superset_node_affinity_value = var.addon_context.superset_node_affinity_value
      superset_db_host_name        = var.addon_context.superset_db_host_name
      superset_db_user_name        = var.addon_context.superset_db_user_name
      superset_db_name             = var.addon_context.superset_db_name
      superset_db_password         = var.addon_context.superset_db_password
      superset_datasources         = var.addon_context.superset_datasources
      okta_client_id               = var.addon_context.okta_client_id
      okta_client_secret           = var.addon_context.okta_client_secret
      okta_base_url                = var.addon_context.okta_base_url
      project_name                 = var.addon_context.project_name
      auth_role_admin              = var.addon_context.auth_role_admin
      auth_role_readonly           = var.addon_context.auth_role_readonly
      secret_key                   = var.addon_context.secret_key
      superset_hostname            = var.addon_context.superset_hostname
      superset_ingress_enable      = var.addon_context.superset_ingress_enable
      superset_service_role_arn    = var.addon_context.superset_service_role_arn
    })])
    description = "Apache superset Helm chart deployment configuration"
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

  depends_on = [
    resource.kubernetes_namespace_v1.this,
    resource.kubernetes_secret.ecr_token,
  ]
}

resource "kubernetes_namespace_v1" "this" {
  count = var.create_kubernetes_namespace && var.kubernetes_namespace != "kube-system" ? 1 : 0
  metadata {
    name = local.name
  }

  timeouts {
    delete = "15m"
  }

  lifecycle {
    ignore_changes = [
      metadata[0].labels,
      metadata[0].annotations,
    ]
  }
}

data "aws_ecr_authorization_token" "ecr_token" {
  registry_id = local.aws_central_account
}

resource "kubernetes_secret" "ecr_token" {
  metadata {
    name      = "apache-superset-ecr"
    namespace = local.name
  }

  data = {
    ".dockerconfigjson" = jsonencode({
      auths = {
        "455714965806.dkr.ecr.${var.addon_context.aws_region_name}.amazonaws.com" = {
          auth = "${data.aws_ecr_authorization_token.ecr_token.authorization_token}"
        }
      }
    })
  }

  type = "kubernetes.io/dockerconfigjson"
}