locals {
  name                = "sentinelone"
  site_key_value      = jsondecode(data.aws_secretsmanager_secret_version.site_key.secret_string)["site-key"]
  aws_central_account = "455714965806" # ann37shared-svc Central account

  # https://charts.sentinelone.com/
  default_helm_config = {
    name  = local.name
    chart = "${path.module}/s1-agent"
    # version          = "24.3.3-x86_64"
    namespace        = local.name
    namespace        = local.name
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml", {
      cluster_name    = var.addon_context.eks_cluster_id
      aws_region_name = var.addon_context.aws_region_name
    })])
    description = "Sentinelone Helm chart deployment configuration"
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
    resource.kubernetes_secret.agent_token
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
    name      = "sentinelone-ecr"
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

data "aws_secretsmanager_secret" "site_key" {
  arn = "arn:aws:secretsmanager:${var.addon_context.aws_region_name}:${local.aws_central_account}:secret:/prod/eks/sentinelone-token-6HQIyY"
}

data "aws_secretsmanager_secret_version" "site_key" {
  secret_id = data.aws_secretsmanager_secret.site_key.id
}

resource "kubernetes_secret" "agent_token" {
  metadata {
    name      = "sentinelone-agent-token"
    namespace = local.name
  }
  data = {
    site-key = local.site_key_value
  }
  depends_on = [
    resource.kubernetes_namespace_v1.this
  ]
}
