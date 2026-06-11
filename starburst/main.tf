locals {
  name = try(var.addon_context.starburst_namespace, "starburst-enterprise")

  # https://github.com/apache/airflow/blob/main/chart/Chart.yaml
  default_helm_config = {
    name  = local.name
    chart = ".terraform/modules/kubernetes_addons/starburst/starburst-enterprise"
    # version          = "0.45.0"
    namespace        = local.name
    create_namespace = false
    values = sensitive([templatefile("${path.module}/values.yaml",
      {
        image_pull_secrets         = var.addon_context.image_pull_secrets
        shared_secret              = var.addon_context.shared_secret
        starburst_host_name        = var.addon_context.starburst_host_name
        starburst_environment_name = var.addon_context.starburst_environment_name
        tls_key_store              = var.addon_context.tls_key_store

        alb_ssl_cert_arn    = var.addon_context.alb_ssl_cert_arn
        alb_subnets         = var.addon_context.alb_subnets
        alb_security_groups = var.addon_context.alb_security_groups
        alb_name            = var.addon_context.alb_name

        starburst_service_db_url           = var.addon_context.starburst_service_db_url
        starburst_resource_group_db_url    = var.addon_context.starburst_resource_group_db_url
        starburst_service_db_user          = var.addon_context.starburst_service_db_user
        starburst_service_db_user_password = var.addon_context.starburst_service_db_user_password

        starburst_insights_jdbc_url           = var.addon_context.starburst_insights_jdbc_url
        starburst_insights_jdbc_user          = var.addon_context.starburst_insights_jdbc_user
        starburst_insights_jdbc_user_password = var.addon_context.starburst_insights_jdbc_user_password

        starburst_service_user          = var.addon_context.starburst_service_user
        starburst_service_user_password = var.addon_context.starburst_service_user_password

        starburst_data_product_user     = var.addon_context.starburst_data_product_user
        starburst_data_product_password = var.addon_context.starburst_data_product_password

        starburst_oauth2_okta_issuer           = var.addon_context.starburst_oauth2_okta_issuer
        starburst_oauth2_okta_client_id        = var.addon_context.starburst_oauth2_okta_client_id
        starburst_oauth2_okta_client_secret    = var.addon_context.starburst_oauth2_okta_client_secret
        starburst_oauth2_okta_public_client_id = var.addon_context.starburst_oauth2_okta_public_client_id
        starburst_acl_authorized_groups        = var.addon_context.starburst_acl_authorized_groups

        starburst_addon_catalogs      = var.addon_context.starburst_addon_catalogs
        starburst_addon_service_users = var.addon_context.starburst_addon_service_users

        starburst_coordinator_requests_memory = var.addon_context.starburst_coordinator_requests_memory
        starburst_coordinator_requests_cpu    = var.addon_context.starburst_coordinator_requests_cpu
        starburst_coordinator_limits_memory   = var.addon_context.starburst_coordinator_limits_memory
        starburst_coordinator_limits_cpu      = var.addon_context.starburst_coordinator_limits_cpu

        starburst_worker_requests_memory = var.addon_context.starburst_worker_requests_memory
        starburst_worker_requests_cpu    = var.addon_context.starburst_worker_requests_cpu
        starburst_worker_limits_memory   = var.addon_context.starburst_worker_limits_memory
        starburst_worker_limits_cpu      = var.addon_context.starburst_worker_limits_cpu
        starburst_nodememoryheadroom     = var.addon_context.starburst_nodememoryheadroom

        starburst_fte_s3_path      = var.addon_context.starburst_fte_s3_path
        starburst_fte_s3_region    = var.addon_context.starburst_fte_s3_region
        starburst_fte_retry_policy = var.addon_context.starburst_fte_retry_policy

        worker_autoscaling_enable                    = var.addon_context.worker_autoscaling_enable
        worker_autoscaling_min_replicas              = var.addon_context.worker_autoscaling_min_replicas
        worker_autoscaling_max_replicas              = var.addon_context.worker_autoscaling_max_replicas
        worker_autoscaling_idle_replicas             = var.addon_context.worker_autoscaling_idle_replicas
        worker_autoscaling_queued_queries_per_worker = var.addon_context.worker_autoscaling_queued_queries_per_worker

        keda_scaler_enable = var.addon_context.keda_scaler_enable

        starburst_node_affinity_key               = var.addon_context.starburst_node_affinity_key
        starburst_node_affinity_coordinator_value = var.addon_context.starburst_node_affinity_coordinator_value
        starburst_node_affinity_worker_value      = var.addon_context.starburst_node_affinity_worker_value

        starburst_sa_name           = var.addon_context.starburst_sa_name
        aws_license_verifier_enable = var.addon_context.aws_license_verifier_enable
      })
    ])
    description = "Starburst Helm chart deployment configuration"
  }
  helm_config = merge(local.default_helm_config, var.helm_config)
}

#-------------------------------------------------
# Starburst Helm Add-on
#-------------------------------------------------
module "helm_addon" {
  source = "../helm-addon"

  helm_config   = local.helm_config
  addon_context = var.addon_context
}
