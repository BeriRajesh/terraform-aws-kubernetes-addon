locals {
  name = try(length(var.kubernetes_namespace) > 0 ? var.kubernetes_namespace : "keda")

  # https://artifacthub.io/packages/helm/keda/keda?modal=install
  default_helm_config = {
    name  = "keda"
    chart = "${path.module}/keda-2-17"
    # repository       = "https://kedacore.github.io/charts"
    # version          = "2.17.0"
    namespace        = var.kubernetes_namespace
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml", {
      cluster_name                 = var.addon_context.eks_cluster_id
      keda_service_acount_role_arn = var.addon_context.keda_service_acount_role_arn
    })])
    description = "keda Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# keda Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context

  depends_on = [
    resource.kubernetes_namespace_v1.this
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
