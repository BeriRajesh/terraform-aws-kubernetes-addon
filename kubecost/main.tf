locals {
  name = "kubecost"

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
      name             = "kubecost"
      chart            = "cost-analyzer"
      repository       = "oci://public.ecr.aws/kubecost"
      version          = "1.103.3"
      namespace        = "kubecost"
    create_namespace = true
    values = [templatefile("${path.module}/values.yaml", {
      kubecost_host_name           = var.addon_context.kubecost_host_name
      ssl_cert_arn               = var.addon_context.alb_ssl_cert_arn
      subnets                    = var.addon_context.alb_subnets
      security_groups            = var.addon_context.alb_security_groups
    })]
    description = "kubecost Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Kubecost Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
}
