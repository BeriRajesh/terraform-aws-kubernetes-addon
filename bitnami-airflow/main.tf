locals {
  name                = try(length(var.kubernetes_namespace) > 0 ? var.kubernetes_namespace : "airflow-bitnami")
  aws_central_account = "455714965806" # ann37shared-svc Central account

  # https://github.com/bitnami/charts/tree/main/bitnami/airflow
  default_helm_config = {
    name             = "airflow-bitnami"
    chart            = "airflow"
    repository       = "oci://registry-1.docker.io/bitnamicharts"
    version          = "22.4.2"
    namespace        = var.kubernetes_namespace
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml", {
      airflow_host_name               = var.addon_context.airflow_host_name
      aws_region_name                 = var.addon_context.aws_region_name
      gitsync_dags_repo               = var.addon_context.gitsync_dags_repo
      gitsync_dags_branch             = var.addon_context.gitsync_dags_branch
      gitsync_plugins_repo            = var.addon_context.gitsync_plugins_repo
      gitsync_plugins_branch          = var.addon_context.gitsync_plugins_branch
      dags_path                       = var.addon_context.dags_path
      dags_repo_identifier            = var.addon_context.dags_repo_identifier
      plugins_path                    = var.addon_context.plugins_path
      plugins_repo_identifier         = var.addon_context.plugins_repo_identifier
      airflow_db_host_name            = var.addon_context.airflow_db_host_name
      airflow_db_user_name            = var.addon_context.airflow_db_user_name
      airflow_db_name                 = var.addon_context.airflow_db_name
      airflow_node_affinity_key       = var.addon_context.airflow_node_affinity_key
      airflow_node_affinity_value     = var.addon_context.airflow_node_affinity_value
      airflow_service_acount_arn      = var.addon_context.airflow_service_acount_arn
      airflow_web_cpu                 = var.addon_context.airflow_web_cpu
      airflow_web_memory              = var.addon_context.airflow_web_memory
      airflow_web_replica_count       = var.addon_context.airflow_web_replica_count
      airflow_scheduler_cpu           = var.addon_context.airflow_scheduler_cpu
      airflow_scheduler_memory        = var.addon_context.airflow_scheduler_memory
      airflow_scheduler_replica_count = var.addon_context.airflow_scheduler_replica_count
      airflow_worker_cpu              = var.addon_context.airflow_worker_cpu
      airflow_worker_memory           = var.addon_context.airflow_worker_memory
      airflow_worker_replica_count    = var.addon_context.airflow_worker_replica_count
      airflow_redis_cpu               = var.addon_context.airflow_redis_cpu
      airflow_redis_memory            = var.addon_context.airflow_redis_memory
    })])
    description = "Bitnami Apache Airflow v2 Helm chart deployment configuration"
  }

  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Bitnami Airflow Helm Add-on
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

resource "kubernetes_manifest" "tg_crd" {
  manifest = {
    apiVersion = "elbv2.k8s.aws/v1beta1"
    kind       = "TargetGroupBinding"

    metadata = {
      name      = local.name
      namespace = local.name
    }

    spec = {
      serviceRef = {
        name = "airflow-bitnami"
        port = "8080"
      }
      targetGroupARN = var.addon_context.airflow_tg_arn
    }
  }
  depends_on = [
    resource.kubernetes_namespace_v1.this,
    module.helm_addon
  ]
}

data "aws_ecr_authorization_token" "ecr_token" {
  registry_id = local.aws_central_account
}

resource "kubernetes_secret" "ecr_token" {
  metadata {
    name      = "airflow-bitnami-ecr"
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
