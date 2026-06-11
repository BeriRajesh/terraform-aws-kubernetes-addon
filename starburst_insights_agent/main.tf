locals {
  name                = try(length(var.kubernetes_namespace) > 0 ? var.kubernetes_namespace : "starburst-insights-agent")
  aws_central_account = "455714965806" # ann37shared-svc Central account

  # https://charts.starburst-insights-agent.com/
  default_helm_config = {
    name             = local.name
    chart            = "${path.module}/insights-agent"
    namespace        = local.name
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml", {
      aws_region_name                 = var.addon_context.aws_region_name
      starburst_insights_db_host_name = var.addon_context.starburst_insights_db_host_name
      starburst_insights_db_name      = var.addon_context.starburst_insights_db_name
      starburst_insights_db_user_name = var.addon_context.starburst_insights_db_user_name
      starburst_insights_db_password  = var.addon_context.starburst_insights_db_password
    })])
    description = "Starburst insights Agent Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Sentinelone Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context

  depends_on = [
    resource.kubernetes_namespace_v1.this,
    resource.kubernetes_secret.ecr_token,
    # resource.kubernetes_secret.agent_token
  ]
}

resource "kubernetes_namespace_v1" "this" {
  count = var.create_kubernetes_namespace && local.name != "kube-system" ? 1 : 0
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
    name      = "starburst-insights-agent-ecr"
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
