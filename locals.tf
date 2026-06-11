locals {

  eks_oidc_issuer_url  = var.eks_oidc_provider != null ? var.eks_oidc_provider : replace(data.aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer, "https://", "")
  eks_cluster_endpoint = var.eks_cluster_endpoint != null ? var.eks_cluster_endpoint : data.aws_eks_cluster.eks_cluster.endpoint
  eks_cluster_version  = var.eks_cluster_version != null ? var.eks_cluster_version : data.aws_eks_cluster.eks_cluster.version

  # Configuration for managing add-ons via ArgoCD.
  argocd_addon_config = {
    agones                    = var.enable_agones ? module.agones[0].argocd_gitops_config : null
    awsEfsCsiDriver           = var.enable_aws_efs_csi_driver ? module.aws_efs_csi_driver[0].argocd_gitops_config : null
    awsFSxCsiDriver           = var.enable_aws_fsx_csi_driver ? module.aws_fsx_csi_driver[0].argocd_gitops_config : null
    awsForFluentBit           = var.enable_aws_for_fluentbit ? module.aws_for_fluent_bit[0].argocd_gitops_config : null
    awsLoadBalancerController = var.enable_aws_load_balancer_controller ? module.aws_load_balancer_controller[0].argocd_gitops_config : null
    awsNodeTerminationHandler = var.enable_aws_node_termination_handler ? module.aws_node_termination_handler[0].argocd_gitops_config : null
    certManager               = var.enable_cert_manager ? module.cert_manager[0].argocd_gitops_config : null
    clusterAutoscaler         = var.enable_cluster_autoscaler ? module.cluster_autoscaler[0].argocd_gitops_config : null
    corednsAutoscaler         = var.enable_amazon_eks_coredns && var.enable_coredns_autoscaler && length(var.coredns_autoscaler_helm_config) > 0 ? module.coredns_autoscaler[0].argocd_gitops_config : null
    datadogOperator           = var.enable_datadog_operator ? module.datadog_operator[0].argocd_gitops_config : null
    grafana                   = var.enable_grafana ? module.grafana[0].argocd_gitops_config : null
    ingressNginx              = var.enable_ingress_nginx ? module.ingress_nginx[0].argocd_gitops_config : null
    metricsServer             = var.enable_metrics_server ? module.metrics_server[0].argocd_gitops_config : null
    # ondat                     = var.enable_ondat ? module.ondat[0].argocd_gitops_config : null
    prometheus           = var.enable_prometheus ? module.prometheus[0].argocd_gitops_config : null
    sparkHistoryServer   = var.enable_spark_history_server ? module.spark_history_server[0].argocd_gitops_config : null
    sparkOperator        = var.enable_spark_k8s_operator ? module.spark_k8s_operator[0].argocd_gitops_config : null
    tetrateIstio         = var.enable_tetrate_istio ? module.tetrate_istio[0].argocd_gitops_config : null
    traefik              = var.enable_traefik ? module.traefik[0].argocd_gitops_config : null
    vault                = var.enable_vault ? module.vault[0].argocd_gitops_config : null
    vpa                  = var.enable_vpa ? module.vpa[0].argocd_gitops_config : null
    yunikorn             = var.enable_yunikorn ? module.yunikorn[0].argocd_gitops_config : null
    argoRollouts         = var.enable_argo_rollouts ? module.argo_rollouts[0].argocd_gitops_config : null
    argoWorkflows        = var.enable_argo_workflows ? module.argo_workflows[0].argocd_gitops_config : null
    karpenter            = var.enable_karpenter ? module.karpenter[0].argocd_gitops_config : null
    kubernetesDashboard  = var.enable_kubernetes_dashboard ? module.kubernetes_dashboard[0].argocd_gitops_config : null
    kubePrometheusStack  = var.enable_kube_prometheus_stack ? module.kube_prometheus_stack[0].argocd_gitops_config : null
    awsCloudWatchMetrics = var.enable_aws_cloudwatch_metrics ? module.aws_cloudwatch_metrics[0].argocd_gitops_config : null
    externalDns          = var.enable_external_dns ? module.external_dns[0].argocd_gitops_config : null
    externalSecrets      = var.enable_external_secrets ? module.external_secrets[0].argocd_gitops_config : null
    velero               = var.enable_velero ? module.velero[0].argocd_gitops_config : null
    promtail             = var.enable_promtail ? module.promtail[0].argocd_gitops_config : null
    calico               = var.enable_calico ? module.calico[0].argocd_gitops_config : null
    #kubecost                = var.enable_kubecost ? module.kubecost[0].argocd_gitops_config : null
    strimziKafkaOperator    = var.enable_strimzi_kafka_operator ? module.strimzi_kafka_operator[0].argocd_gitops_config : null
    smb_csi_driver          = var.enable_smb_csi_driver ? module.smb_csi_driver[0].argocd_gitops_config : null
    chaos_mesh              = var.enable_chaos_mesh ? module.chaos_mesh[0].argocd_gitops_config : null
    cilium                  = var.enable_cilium ? module.cilium[0].argocd_gitops_config : null
    gatekeeper              = var.enable_gatekeeper ? module.gatekeeper[0].argocd_gitops_config : null
    kyverno                 = var.enable_kyverno ? { enable = true } : null
    kyverno_policies        = var.enable_kyverno ? { enable = true } : null
    kyverno_policy_reporter = var.enable_kyverno ? { enable = true } : null
    nvidiaDevicePlugin      = var.enable_nvidia_device_plugin ? module.nvidia_device_plugin[0].argocd_gitops_config : null
    consul                  = var.enable_consul ? module.consul[0].argocd_gitops_config : null
    thanos                  = var.enable_thanos ? module.thanos[0].argocd_gitops_config : null
    kubeStateMetrics        = var.enable_kube_state_metrics ? module.kube_state_metrics[0].argocd_gitops_config : null
  }

  addon_context = {
    aws_caller_identity_account_id = data.aws_caller_identity.current.account_id
    aws_caller_identity_arn        = data.aws_caller_identity.current.arn
    aws_eks_cluster_endpoint       = local.eks_cluster_endpoint
    aws_partition_id               = data.aws_partition.current.partition
    aws_region_name                = data.aws_region.current.name
    eks_cluster_id                 = data.aws_eks_cluster.eks_cluster.id
    eks_oidc_issuer_url            = local.eks_oidc_issuer_url
    eks_oidc_provider_arn          = "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/${local.eks_oidc_issuer_url}"
    tags                           = var.tags
    irsa_iam_role_path             = var.irsa_iam_role_path
    irsa_iam_permissions_boundary  = var.irsa_iam_permissions_boundary
  }

  # For addons that pull images from a region-specific ECR container registry by default
  # for more information see: https://docs.aws.amazon.com/eks/latest/userguide/add-ons-images.html
  amazon_container_image_registry_uris = merge(
    {
      af-south-1     = "877085696533.dkr.ecr.af-south-1.amazonaws.com",
      ap-east-1      = "800184023465.dkr.ecr.ap-east-1.amazonaws.com",
      ap-northeast-1 = "602401143452.dkr.ecr.ap-northeast-1.amazonaws.com",
      ap-northeast-2 = "602401143452.dkr.ecr.ap-northeast-2.amazonaws.com",
      ap-northeast-3 = "602401143452.dkr.ecr.ap-northeast-3.amazonaws.com",
      ap-south-1     = "602401143452.dkr.ecr.ap-south-1.amazonaws.com",
      ap-southeast-1 = "602401143452.dkr.ecr.ap-southeast-1.amazonaws.com",
      ap-southeast-2 = "602401143452.dkr.ecr.ap-southeast-2.amazonaws.com",
      ap-southeast-3 = "296578399912.dkr.ecr.ap-southeast-3.amazonaws.com",
      ca-central-1   = "602401143452.dkr.ecr.ca-central-1.amazonaws.com",
      cn-north-1     = "918309763551.dkr.ecr.cn-north-1.amazonaws.com.cn",
      cn-northwest-1 = "961992271922.dkr.ecr.cn-northwest-1.amazonaws.com.cn",
      eu-central-1   = "602401143452.dkr.ecr.eu-central-1.amazonaws.com",
      eu-north-1     = "602401143452.dkr.ecr.eu-north-1.amazonaws.com",
      eu-south-1     = "590381155156.dkr.ecr.eu-south-1.amazonaws.com",
      eu-west-1      = "602401143452.dkr.ecr.eu-west-1.amazonaws.com",
      eu-west-2      = "602401143452.dkr.ecr.eu-west-2.amazonaws.com",
      eu-west-3      = "602401143452.dkr.ecr.eu-west-3.amazonaws.com",
      me-south-1     = "558608220178.dkr.ecr.me-south-1.amazonaws.com",
      me-central-1   = "759879836304.dkr.ecr.me-central-1.amazonaws.com",
      sa-east-1      = "602401143452.dkr.ecr.sa-east-1.amazonaws.com",
      us-east-1      = "602401143452.dkr.ecr.us-east-1.amazonaws.com",
      us-east-2      = "602401143452.dkr.ecr.us-east-2.amazonaws.com",
      us-gov-east-1  = "151742754352.dkr.ecr.us-gov-east-1.amazonaws.com",
      us-gov-west-1  = "013241004608.dkr.ecr.us-gov-west-1.amazonaws.com",
      us-west-1      = "602401143452.dkr.ecr.us-west-1.amazonaws.com",
      us-west-2      = "602401143452.dkr.ecr.us-west-2.amazonaws.com"
    },
    var.custom_image_registry_uri
  )
  airbyte_context = merge(
    local.addon_context, {
      airbyte_service_acount_arn          = var.enable_airbyte ? var.airbyte_addon_context.airbyte_service_acount_arn : null
      airbyte_host_name                   = var.enable_airbyte ? var.airbyte_addon_context.airbyte_host_name : null
      db_host_name                        = var.enable_airbyte ? var.airbyte_addon_context.db_host_name : null
      db_user_name                        = var.enable_airbyte ? var.airbyte_addon_context.db_user_name : null
      db_user_password_secret             = var.enable_airbyte ? var.airbyte_addon_context.db_user_password_secret : null
      db_user_password_secret_key         = var.enable_airbyte ? var.airbyte_addon_context.db_user_password_secret_key : null
      db_name                             = var.enable_airbyte ? var.airbyte_addon_context.db_name : null
      alb_ssl_cert_arn                    = var.enable_airbyte ? var.airbyte_addon_context.alb_ssl_cert_arn : null
      alb_subnets                         = var.enable_airbyte ? var.airbyte_addon_context.alb_subnets : null
      alb_security_groups                 = var.enable_airbyte ? var.airbyte_addon_context.alb_security_groups : null
      alb_auth-idp-oidc                   = var.enable_airbyte ? var.airbyte_addon_context.alb_auth-idp-oidc : null
      alb_auth-on-unauthenticated-request = var.enable_airbyte ? var.airbyte_addon_context.alb_auth-on-unauthenticated-request : null
      alb_auth-scope                      = var.enable_airbyte ? var.airbyte_addon_context.alb_auth-scope : null
      alb_auth-type                       = var.enable_airbyte ? var.airbyte_addon_context.alb_auth-type : null
      alb_auth-session-cookie             = var.enable_airbyte ? var.airbyte_addon_context.alb_auth-session-cookie : null
      alb_auth-session-timeout            = var.enable_airbyte ? var.airbyte_addon_context.alb_auth-session-timeout : null
      airbyte_node_affinity_key           = var.enable_airbyte ? var.airbyte_addon_context.airbyte_node_affinity_key : null
      airbyte_node_affinity_value         = var.enable_airbyte ? var.airbyte_addon_context.airbyte_node_affinity_value : null
    }
  )
  airbyte_pro_context = merge(
    local.addon_context, {
      airbyte_service_acount_arn                     = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_service_acount_arn : null
      db_host_name                                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.db_host_name : null
      db_user_name                                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.db_user_name : null
      db_name                                        = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.db_name : null
      airbyte_node_affinity_key                      = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_node_affinity_key : null
      airbyte_node_affinity_value                    = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_node_affinity_value : null
      auth_admin_username                            = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.auth_admin_username : null
      auth_admin_password                            = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.auth_admin_password : null
      airbyte_host_name                              = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_host_name : null
      airbyte_initial_user_first_name                = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.initial_user_first_name : null
      airbyte_initial_user_last_name                 = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.initial_user_last_name : null
      airbyte_auth_type                              = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_auth_type : null
      airbyte_auth_domain                            = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_auth_domain : null
      airbyte_okta_login_app_name                    = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_okta_login_app_name : null
      s3_storage_path                                = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.s3_storage_path : null
      region                                         = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.region : null
      s3_auth_type                                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.s3_auth_type : null
      airbyte_bootloader_memory                      = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_bootloader_memory : null
      airbyte_bootloader_cpu                         = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_bootloader_cpu : null
      airbyte_connector_builder_server_replica_count = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_connector_builder_server_replica_count : null
      airbyte_connector_builder_server_cpu           = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_connector_builder_server_cpu : null
      airbyte_connector_builder_server_memory        = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_connector_builder_server_memory : null
      airbyte_cron_replica_count                     = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_cron_replica_count : null
      airbyte_cron_cpu                               = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_cron_cpu : null
      airbyte_cron_memory                            = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_cron_memory : null
      airbyte_pod_sweeper_cpu                        = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_pod_sweeper_cpu : null
      airbyte_pod_sweeper_memory                     = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_pod_sweeper_memory : null
      airbyte_server_replica_count                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_server_replica_count : null
      airbyte_server_cpu                             = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_server_cpu : null
      airbyte_server_memory                          = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_server_memory : null
      airbyte_temporal_replica_count                 = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_temporal_replica_count : null
      airbyte_temporal_replica_memory                = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_temporal_replica_memory : null
      airbyte_temporal_replica_cpu                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_temporal_replica_cpu : null
      airbyte_webapp_replica_count                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_webapp_replica_count : null
      airbyte_webapp_cpu                             = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_webapp_cpu : null
      airbyte_webapp_memory                          = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_webapp_memory : null
      airbyte_worker_replica_count                   = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_worker_replica_count : null
      airbyte_worker_cpu                             = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_worker_cpu : null
      airbyte_worker_memory                          = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_worker_memory : null
      airbyte_workload_launcher_replica_count        = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_workload_launcher_replica_count : null
      airbyte_workload_launcher_cpu                  = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_workload_launcher_cpu : null
      airbyte_workload_launcher_memory               = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_workload_launcher_memory : null
      airbyte_keycloak_reset                         = var.enable_airbyte_pro ? var.airbyte_pro_addon_context.airbyte_keycloak_reset : null
    }
  )

  kubecost_context = merge(
    local.addon_context, {
      kubecost_host_name  = var.enable_kubecost ? var.kubecost_addon_context.kubecost_host_name : null
      alb_ssl_cert_arn    = var.enable_kubecost ? var.kubecost_addon_context.alb_ssl_cert_arn : null
      alb_subnets         = var.enable_kubecost ? var.kubecost_addon_context.alb_subnets : null
      alb_security_groups = var.enable_kubecost ? var.kubecost_addon_context.alb_security_groups : null
  })

  milvus_context = merge(
    local.addon_context, {
      milvus_host_name           = var.enable_milvus ? var.milvus_addon_context.milvus_host_name : null
      alb_ssl_cert_arn           = var.enable_milvus ? var.milvus_addon_context.alb_ssl_cert_arn : null
      alb_subnets                = var.enable_milvus ? var.milvus_addon_context.alb_subnets : null
      alb_security_groups        = var.enable_milvus ? var.milvus_addon_context.alb_security_groups : null
      milvus_node_affinity_key   = var.enable_milvus ? var.milvus_addon_context.milvus_node_affinity_key : null
      milvus_node_affinity_value = var.enable_milvus ? var.milvus_addon_context.milvus_node_affinity_value : null
      milvus_attu_host_name      = var.enable_milvus ? var.milvus_addon_context.milvus_attu_host_name : null
      milvus_s3_bucket_name      = var.enable_milvus ? var.milvus_addon_context.milvus_s3_bucket_name : null
      milvus_s3_bucket_root_path = var.enable_milvus ? var.milvus_addon_context.milvus_s3_bucket_root_path : null
      datanode_replicas          = var.enable_milvus ? var.milvus_addon_context.datanode_replicas : null
      indexnode_replicas         = var.enable_milvus ? var.milvus_addon_context.indexnode_replicas : null
      querynode_replicas         = var.enable_milvus ? var.milvus_addon_context.querynode_replicas : null
      enable_attu                = var.enable_milvus ? var.milvus_addon_context.enable_attu : null
  })

  trino_context = merge(
    local.addon_context, {
      trino_host_name                   = var.enable_trino ? var.trino_addon_context.trino_host_name : null
      alb_ssl_cert_arn                  = var.enable_trino ? var.trino_addon_context.alb_ssl_cert_arn : null
      alb_subnets                       = var.enable_trino ? var.trino_addon_context.alb_subnets : null
      alb_security_groups               = var.enable_trino ? var.trino_addon_context.alb_security_groups : null
      trino_coordinator_affinity_key    = var.enable_trino ? var.trino_addon_context.trino_coordinator_affinity_key : null
      trino_coordinator_affinity_value  = var.enable_trino ? var.trino_addon_context.trino_coordinator_affinity_value : null
      trino_worker_affinity_key         = var.enable_trino ? var.trino_addon_context.trino_worker_affinity_key : null
      trino_worker_affinity_value       = var.enable_trino ? var.trino_addon_context.trino_worker_affinity_value : null
      trino_oauth2_okta_issuer          = var.enable_trino ? var.trino_addon_context.trino_oauth2_okta_issuer : null
      trino_oauth2_okta_client_id       = var.enable_trino ? var.trino_addon_context.trino_oauth2_okta_client_id : null
      trino_oauth2_okta_client_secret   = var.enable_trino ? var.trino_addon_context.trino_oauth2_okta_client_secret : null
      shared_secret                     = var.enable_trino ? var.trino_addon_context.shared_secret : null
      trino_addon_catalogs              = var.enable_trino ? var.trino_addon_context.trino_addon_catalogs : null
      trino_service_role_arn            = var.enable_trino ? var.trino_addon_context.trino_service_role_arn : null
      trino_fte_s3_path                 = var.enable_trino ? try(var.trino_addon_context.trino_fte_s3_path, null) : null
      trino_fte_s3_region               = var.enable_trino ? try(var.trino_addon_context.trino_fte_s3_region, "us-east-1") : null
      trino_fte_retry_policy            = var.enable_trino ? try(var.trino_addon_context.trino_fte_retry_policy, "TASK") : null
      trino_coordinator_requests_memory = var.enable_trino ? try(var.trino_addon_context.trino_coordinator_requests_memory, "8Gi") : null
      trino_coordinator_requests_cpu    = var.enable_trino ? try(var.trino_addon_context.trino_coordinator_requests_cpu, "4") : null
      trino_coordinator_limits_memory   = var.enable_trino ? try(var.trino_addon_context.trino_coordinator_limits_memory, "8Gi") : null
      trino_coordinator_limits_cpu      = var.enable_trino ? try(var.trino_addon_context.trino_coordinator_limits_cpu, "4") : null
      trino_worker_requests_memory      = var.enable_trino ? try(var.trino_addon_context.trino_worker_requests_memory, "8Gi") : null
      trino_worker_requests_cpu         = var.enable_trino ? try(var.trino_addon_context.trino_worker_requests_cpu, "4") : null
      trino_worker_limits_memory        = var.enable_trino ? try(var.trino_addon_context.trino_worker_limits_memory, "8Gi") : null
      trino_worker_limits_cpu           = var.enable_trino ? try(var.trino_addon_context.trino_worker_limits_cpu, "4") : null
      trino_query_maxmemory             = var.enable_trino ? try(var.trino_addon_context.trino_query_maxmemory, "4GB") : null
      trino_worker_count                = var.enable_trino ? try(var.trino_addon_context.trino_worker_count, "1") : null
      trino_environment_name            = var.enable_trino ? try(var.trino_addon_context.trino_environment_name, replace(join("", regex("^(.*)\\.annalect\\.com$", var.trino_addon_context.trino_host_name)), "-", "")) : null
  })

  airflow_context = merge(
    local.addon_context, {
      airflow_host_name           = var.enable_airflow ? var.airflow_addon_context.airflow_host_name : null
      alb_ssl_cert_arn            = var.enable_airflow ? var.airflow_addon_context.alb_ssl_cert_arn : null
      alb_subnets                 = var.enable_airflow ? var.airflow_addon_context.alb_subnets : null
      alb_security_groups         = var.enable_airflow ? var.airflow_addon_context.alb_security_groups : null
      gitsync_repo                = var.enable_airflow ? var.airflow_addon_context.gitsync_repo : null
      gitsync_branch              = var.enable_airflow ? var.airflow_addon_context.gitsync_branch : null
      dags_subpath                = var.enable_airflow ? var.airflow_addon_context.dags_subpath : null
      airflow_node_affinity_key   = var.enable_airflow ? var.airflow_addon_context.airflow_node_affinity_key : null
      airflow_node_affinity_value = var.enable_airflow ? var.airflow_addon_context.airflow_node_affinity_value : null
    }
  )

  bitnami_airflow_context = merge(
    local.addon_context, {
      airflow_host_name               = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_host_name : null
      gitsync_dags_repo               = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.gitsync_dags_repo : null
      gitsync_dags_branch             = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.gitsync_dags_branch : null
      gitsync_plugins_repo            = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.gitsync_plugins_repo : null
      gitsync_plugins_branch          = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.gitsync_plugins_branch : null
      dags_path                       = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.dags_path : null
      dags_repo_identifier            = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.dags_repo_identifier : null
      plugins_path                    = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.plugins_path : null
      plugins_repo_identifier         = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.plugins_repo_identifier : null
      airflow_node_affinity_key       = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_node_affinity_key : null
      airflow_node_affinity_value     = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_node_affinity_value : null
      airflow_db_host_name            = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_db_host_name : null
      airflow_db_user_name            = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_db_user_name : null
      airflow_db_name                 = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_db_name : null
      airflow_service_acount_arn      = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_service_acount_arn : null
      airflow_web_cpu                 = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_web_cpu : null
      airflow_web_memory              = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_web_memory : null
      airflow_web_replica_count       = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_web_replica_count : null
      airflow_scheduler_cpu           = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_scheduler_cpu : null
      airflow_scheduler_memory        = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_scheduler_memory : null
      airflow_scheduler_replica_count = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_scheduler_replica_count : null
      airflow_worker_cpu              = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_worker_cpu : null
      airflow_worker_memory           = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_worker_memory : null
      airflow_worker_replica_count    = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_worker_replica_count : null
      airflow_redis_cpu               = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_redis_cpu : null
      airflow_redis_memory            = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_redis_memory : null
      airflow_tg_arn                  = var.enable_bitnami_airflow ? var.bitnami_airflow_addon_context.airflow_tg_arn : null
    }
  )

  starburst_context = merge(
    local.addon_context, {
      starburst_host_name        = var.enable_starburst ? try(var.starburst_addon_context.starburst_host_name, null) : null
      starburst_namespace        = var.enable_starburst ? try(var.starburst_addon_context.starburst_namespace, "starburst-enterprise") : null
      image_pull_secrets         = var.enable_starburst ? try(var.starburst_addon_context.image_pull_secrets, null) : null
      shared_secret              = var.enable_starburst ? try(var.starburst_addon_context.shared_secret, null) : null
      starburst_host_name        = var.enable_starburst ? try(var.starburst_addon_context.starburst_host_name, null) : null
      starburst_environment_name = var.enable_starburst ? try(var.starburst_addon_context.starburst_environment_name, join("", regex("^(.*)\\.annalect\\.com$", var.starburst_addon_context.starburst_host_name))) : null
      tls_key_store              = var.enable_starburst ? try(var.starburst_addon_context.tls_key_store, null) : null

      alb_ssl_cert_arn    = var.enable_starburst ? try(var.starburst_addon_context.alb_ssl_cert_arn, null) : null
      alb_subnets         = var.enable_starburst ? try(var.starburst_addon_context.alb_subnets, null) : null
      alb_security_groups = var.enable_starburst ? try(var.starburst_addon_context.alb_security_groups, null) : null
      alb_name            = var.enable_starburst ? try(var.starburst_addon_context.alb_name, null) : null

      starburst_sa_name                  = var.enable_starburst ? try(var.starburst_addon_context.starburst_sa_name, "starburst-enterprise-sa") : null
      starburst_service_db_url           = var.enable_starburst ? try(var.starburst_addon_context.starburst_service_db_url, null) : null
      starburst_resource_group_db_url    = var.enable_starburst ? try(var.starburst_addon_context.starburst_resource_group_db_url, null) : null
      starburst_service_db_user          = var.enable_starburst ? try(var.starburst_addon_context.starburst_service_db_user, null) : null
      starburst_service_db_user_password = var.enable_starburst ? try(var.starburst_addon_context.starburst_service_db_user_password, null) : null

      starburst_insights_jdbc_url           = var.enable_starburst ? try(var.starburst_addon_context.starburst_insights_jdbc_url, null) : null
      starburst_insights_jdbc_user          = var.enable_starburst ? try(var.starburst_addon_context.starburst_insights_jdbc_user, null) : null
      starburst_insights_jdbc_user_password = var.enable_starburst ? try(var.starburst_addon_context.starburst_insights_jdbc_user_password, null) : null

      starburst_service_user          = var.enable_starburst ? try(var.starburst_addon_context.starburst_service_user, null) : null
      starburst_service_user_password = var.enable_starburst ? try(var.starburst_addon_context.starburst_service_user_password, null) : null

      starburst_data_product_user     = var.enable_starburst ? try(var.starburst_addon_context.starburst_data_product_user, null) : null
      starburst_data_product_password = var.enable_starburst ? try(var.starburst_addon_context.starburst_data_product_password, null) : null

      starburst_oauth2_okta_issuer           = var.enable_starburst ? try(var.starburst_addon_context.starburst_oauth2_okta_issuer, null) : null
      starburst_oauth2_okta_client_id        = var.enable_starburst ? try(var.starburst_addon_context.starburst_oauth2_okta_client_id, null) : null
      starburst_oauth2_okta_client_secret    = var.enable_starburst ? try(var.starburst_addon_context.starburst_oauth2_okta_client_secret, null) : null
      starburst_oauth2_okta_public_client_id = var.enable_starburst ? try(var.starburst_addon_context.starburst_oauth2_okta_public_client_id, var.starburst_addon_context.starburst_oauth2_okta_client_id) : null
      starburst_acl_authorized_groups        = var.enable_starburst ? try(var.starburst_addon_context.starburst_acl_authorized_groups, null) : null

      starburst_addon_catalogs      = var.enable_starburst ? try(var.starburst_addon_context.starburst_addon_catalogs, null) : null
      starburst_addon_service_users = var.enable_starburst ? try(var.starburst_addon_context.starburst_addon_service_users, null) : null

      starburst_coordinator_requests_memory = var.enable_starburst ? try(var.starburst_addon_context.starburst_coordinator_requests_memory, "8Gi") : null
      starburst_coordinator_requests_cpu    = var.enable_starburst ? try(var.starburst_addon_context.starburst_coordinator_requests_cpu, "4") : null
      starburst_coordinator_limits_memory   = var.enable_starburst ? try(var.starburst_addon_context.starburst_coordinator_limits_memory, "8Gi") : null
      starburst_coordinator_limits_cpu      = var.enable_starburst ? try(var.starburst_addon_context.starburst_coordinator_limits_cpu, "4") : null

      starburst_worker_requests_memory = var.enable_starburst ? try(var.starburst_addon_context.starburst_worker_requests_memory, "8Gi") : null
      starburst_worker_requests_cpu    = var.enable_starburst ? try(var.starburst_addon_context.starburst_worker_requests_cpu, "4") : null
      starburst_worker_limits_memory   = var.enable_starburst ? try(var.starburst_addon_context.starburst_worker_limits_memory, "8Gi") : null
      starburst_worker_limits_cpu      = var.enable_starburst ? try(var.starburst_addon_context.starburst_worker_limits_cpu, "4") : null
      starburst_nodememoryheadroom     = var.enable_starburst ? try(var.starburst_addon_context.starburst_nodememoryheadroom, "4Gi") : null

      starburst_fte_s3_path      = var.enable_starburst ? try(var.starburst_addon_context.starburst_fte_s3_path, null) : null
      starburst_fte_s3_region    = var.enable_starburst ? try(var.starburst_addon_context.starburst_fte_s3_region, "us-east-1") : null
      starburst_fte_retry_policy = var.enable_starburst ? try(var.starburst_addon_context.starburst_fte_retry_policy, "TASK") : null

      worker_autoscaling_enable                    = var.enable_starburst ? try(var.starburst_addon_context.worker_autoscaling_enable, "false") : null
      worker_autoscaling_min_replicas              = var.enable_starburst ? try(var.starburst_addon_context.worker_autoscaling_min_replicas, 2) : null
      worker_autoscaling_max_replicas              = var.enable_starburst ? try(var.starburst_addon_context.worker_autoscaling_max_replicas, 3) : null
      worker_autoscaling_idle_replicas             = var.enable_starburst ? try(var.starburst_addon_context.worker_autoscaling_idle_replicas, 1) : null
      worker_autoscaling_queued_queries_per_worker = var.enable_starburst ? try(var.starburst_addon_context.worker_autoscaling_queued_queries_per_worker, 3) : null

      keda_scaler_enable = var.enable_starburst ? try(var.starburst_addon_context.keda_scaler_enable, "false") : null

      starburst_node_affinity_key               = var.enable_starburst ? try(var.starburst_addon_context.starburst_node_affinity_key, "apps") : null
      starburst_node_affinity_coordinator_value = var.enable_starburst ? try(var.starburst_addon_context.starburst_node_affinity_coordinator_value, "sep-coordinator") : null
      starburst_node_affinity_worker_value      = var.enable_starburst ? try(var.starburst_addon_context.starburst_node_affinity_worker_value, "sep-worker") : null

      aws_license_verifier_enable = var.enable_starburst ? try(var.starburst_addon_context.aws_license_verifier_enable, "false") : null
    }
  )

  grafana_context = merge(
    local.addon_context, {
      grafana_host_name                 = var.enable_grafana ? var.grafana_addon_context.grafana_host_name : null
      alb_ssl_cert_arn                  = var.enable_grafana ? var.grafana_addon_context.alb_ssl_cert_arn : null
      alb_subnets                       = var.enable_grafana ? var.grafana_addon_context.alb_subnets : null
      alb_security_groups               = var.enable_grafana ? var.grafana_addon_context.alb_security_groups : null
      rds_database_host                 = var.enable_grafana ? var.grafana_addon_context.rds_database_host : null
      rds_database_username             = var.enable_grafana ? var.grafana_addon_context.rds_database_username : null
      rds_database_password             = var.enable_grafana ? var.grafana_addon_context.rds_database_password : null
      smtp_host_name                    = var.enable_grafana ? var.grafana_addon_context.smtp_host_name : null
      smtp_user_name                    = var.enable_grafana ? var.grafana_addon_context.smtp_user_name : null
      smtp_user_password                = var.enable_grafana ? var.grafana_addon_context.smtp_user_password : null
      smtp_email                        = var.enable_grafana ? var.grafana_addon_context.smtp_email : null
      grafana_admin_username            = var.enable_grafana ? var.grafana_addon_context.grafana_admin_username : null
      grafana_admin_password            = var.enable_grafana ? var.grafana_addon_context.grafana_admin_password : null
      grafana_oauth2_okta_client_id     = var.enable_grafana ? var.grafana_addon_context.grafana_oauth2_okta_client_id : null
      grafana_oauth2_okta_client_secret = var.enable_grafana ? var.grafana_addon_context.grafana_oauth2_okta_client_secret : null
      grafana_datasources               = var.enable_grafana ? var.grafana_addon_context.grafana_datasources : null
      grafana_cross_account_role        = var.enable_grafana ? var.grafana_addon_context.grafana_cross_account_role : null
      database_name                     = var.enable_grafana ? var.grafana_addon_context.database_name : null
      root_url                          = var.enable_grafana ? var.grafana_addon_context.root_url : null
    }
  )
  adot_collector_context = merge(
    local.addon_context, {
      amazon_prometheus_workspace_endpoint = var.enable_adot_collector ? var.adot_collector_addon_context.amazon_prometheus_workspace_endpoint : null
      amazon_prometheus_workspace_region   = var.enable_adot_collector ? var.adot_collector_addon_context.amazon_prometheus_workspace_region : null
      trusting_account_name                = var.enable_adot_collector ? var.adot_collector_addon_context.trusting_account_name : null
      cluster                              = var.enable_adot_collector ? var.adot_collector_addon_context.cluster : null
    }
  )
  aws_load_balancer_context = merge(
    local.addon_context, {
      vpc_id = var.enable_aws_load_balancer ? var.aws_load_balancer_addon_context.vpc_id : null
    }
  )

  pinot_context = merge(
    local.addon_context, {
      pinot_host_name                      = var.enable_pinot ? var.pinot_addon_context.pinot_host_name : null
      pinot_broker_host_name               = var.enable_pinot ? var.pinot_addon_context.pinot_broker_host_name : null
      alb_ssl_cert_arn                     = var.enable_pinot ? var.pinot_addon_context.alb_ssl_cert_arn : null
      alb_subnets                          = var.enable_pinot ? var.pinot_addon_context.alb_subnets : null
      alb_security_groups                  = var.enable_pinot ? var.pinot_addon_context.alb_security_groups : null
      pinot_cluster_name                   = var.enable_pinot ? var.pinot_addon_context.pinot_cluster_name : null
      pinot_s3_bucket_uri                  = var.enable_pinot ? var.pinot_addon_context.pinot_s3_bucket_uri : null
      pinot_s3_bucket_region               = var.enable_pinot ? var.pinot_addon_context.pinot_s3_bucket_region : null
      pinot_server_size                    = var.enable_pinot ? var.pinot_addon_context.pinot_server_size : null
      pinot_controller_size                = var.enable_pinot ? var.pinot_addon_context.pinot_controller_size : null
      pinot_node_affinity_key              = var.enable_pinot ? var.pinot_addon_context.pinot_node_affinity_key : null
      pinot_access_token                   = var.enable_pinot ? var.pinot_addon_context.pinot_access_token : null
      aws_access_key                       = var.enable_pinot ? var.pinot_addon_context.aws_access_key : null
      aws_secret_key                       = var.enable_pinot ? var.pinot_addon_context.aws_secret_key : null
      broker_replicas                      = var.enable_pinot ? var.pinot_addon_context.broker_replicas : null
      zookeeper_replicas                   = var.enable_pinot ? var.pinot_addon_context.zookeeper_replicas : null
      controller_replicas                  = var.enable_pinot ? var.pinot_addon_context.controller_replicas : null
      server_replicas                      = var.enable_pinot ? var.pinot_addon_context.server_replicas : null
      pinot_controller_node_affinity_value = var.enable_pinot ? var.pinot_addon_context.pinot_controller_node_affinity_value : null
      pinot_broker_node_affinity_value     = var.enable_pinot ? var.pinot_addon_context.pinot_broker_node_affinity_value : null
      pinot_server_node_affinity_value     = var.enable_pinot ? var.pinot_addon_context.pinot_server_node_affinity_value : null
      pinot_zookeeper_node_affinity_value  = var.enable_pinot ? var.pinot_addon_context.pinot_zookeeper_node_affinity_value : null
      controller_requests_cpu              = var.enable_pinot ? var.pinot_addon_context.controller_requests_cpu : null
      controller_requests_memory           = var.enable_pinot ? var.pinot_addon_context.controller_requests_memory : null
      controller_limits_cpu                = var.enable_pinot ? var.pinot_addon_context.controller_limits_cpu : null
      controller_limits_memory             = var.enable_pinot ? var.pinot_addon_context.controller_limits_memory : null
      broker_requests_cpu                  = var.enable_pinot ? var.pinot_addon_context.broker_requests_cpu : null
      broker_requests_memory               = var.enable_pinot ? var.pinot_addon_context.broker_requests_memory : null
      broker_limits_cpu                    = var.enable_pinot ? var.pinot_addon_context.broker_limits_cpu : null
      broker_limits_memory                 = var.enable_pinot ? var.pinot_addon_context.broker_limits_memory : null
      server_requests_cpu                  = var.enable_pinot ? var.pinot_addon_context.server_requests_cpu : null
      server_requests_memory               = var.enable_pinot ? var.pinot_addon_context.server_requests_memory : null
      server_limits_cpu                    = var.enable_pinot ? var.pinot_addon_context.server_limits_cpu : null
      server_limits_memory                 = var.enable_pinot ? var.pinot_addon_context.server_limits_memory : null
      zookeeper_requests_cpu               = var.enable_pinot ? var.pinot_addon_context.zookeeper_requests_cpu : null
      zookeeper_requests_memory            = var.enable_pinot ? var.pinot_addon_context.zookeeper_requests_memory : null
      zookeeper_limits_cpu                 = var.enable_pinot ? var.pinot_addon_context.zookeeper_limits_cpu : null
      zookeeper_limits_memory              = var.enable_pinot ? var.pinot_addon_context.zookeeper_limits_memory : null
      broker_alb_name                      = var.enable_pinot ? var.pinot_addon_context.broker_alb_name : null
      controller_alb_name                  = var.enable_pinot ? var.pinot_addon_context.controller_alb_name : null
    }
  )

  secoda_addon_context = merge(
    local.addon_context, {
      api_requests_cpu         = var.enable_secoda ? var.secoda_addon_context.api_requests_cpu : null
      api_requests_memory      = var.enable_secoda ? var.secoda_addon_context.api_requests_memory : null
      api_limits_cpu           = var.enable_secoda ? var.secoda_addon_context.api_limits_cpu : null
      api_limits_memory        = var.enable_secoda ? var.secoda_addon_context.api_limits_memory : null
      frontend_requests_cpu    = var.enable_secoda ? var.secoda_addon_context.frontend_requests_cpu : null
      frontend_requests_memory = var.enable_secoda ? var.secoda_addon_context.frontend_requests_memory : null
      frontend_limits_cpu      = var.enable_secoda ? var.secoda_addon_context.frontend_limits_cpu : null
      frontend_limits_memory   = var.enable_secoda ? var.secoda_addon_context.frontend_limits_memory : null
      secoda_affinity_key      = var.enable_secoda ? var.secoda_addon_context.secoda_affinity_key : null
      secoda_affinity_value    = var.enable_secoda ? var.secoda_addon_context.secoda_affinity_value : null
    }
  )

  ranger_context = merge(
    local.addon_context, {
      ranger_host_name    = var.enable_ranger ? try(var.ranger_addon_context.ranger_host_name, null) : null
      image_pull_secrets  = var.enable_ranger ? try(var.ranger_addon_context.image_pull_secrets, "ecr-pull-secret") : null
      alb_ssl_cert_arn    = var.enable_ranger ? try(var.ranger_addon_context.alb_ssl_cert_arn, null) : null
      alb_subnets         = var.enable_ranger ? try(var.ranger_addon_context.alb_subnets, null) : null
      alb_security_groups = var.enable_ranger ? try(var.ranger_addon_context.alb_security_groups, null) : null
      alb_name            = var.enable_ranger ? try(var.ranger_addon_context.alb_name, null) : null

      ranger_admin_requests_memory = var.enable_ranger ? try(var.ranger_addon_context.ranger_admin_requests_memory, "1Gi") : null
      ranger_admin_requests_cpu    = var.enable_ranger ? try(var.ranger_addon_context.ranger_admin_requests_cpu, "1") : null
      ranger_admin_limits_memory   = var.enable_ranger ? try(var.ranger_addon_context.ranger_admin_limits_memory, "1Gi") : null
      ranger_admin_limits_cpu      = var.enable_ranger ? try(var.ranger_addon_context.ranger_admin_limits_cpu, "1") : null

      ranger_usersync_requests_memory = var.enable_ranger ? try(var.ranger_addon_context.ranger_usersync_requests_memory, "1Gi") : null
      ranger_usersync_requests_cpu    = var.enable_ranger ? try(var.ranger_addon_context.ranger_usersync_requests_cpu, "0.5") : null
      ranger_usersync_limits_memory   = var.enable_ranger ? try(var.ranger_addon_context.ranger_usersync_limits_memory, "1Gi") : null
      ranger_usersync_limits_cpu      = var.enable_ranger ? try(var.ranger_addon_context.ranger_usersync_limits_cpu, "0.5") : null

      ranger_starburst_service = var.enable_ranger ? try(var.ranger_addon_context.ranger_starburst_service, null) : null
      ranger_usersync_enable   = var.enable_ranger ? try(var.ranger_addon_context.ranger_usersync_enable, "false") : null
      ranger_ingress_type      = var.enable_ranger ? try(var.ranger_addon_context.ranger_ingress_type, "clusterIp") : null # Set ranger_ingress_type to ingress to create new ALB.
      ranger_admin_password    = var.enable_ranger ? try(var.ranger_addon_context.ranger_admin_password, null) : null
      ranger_tagsync_password  = var.enable_ranger ? try(var.ranger_addon_context.ranger_tagsync_password, null) : null
      ranger_usersync_password = var.enable_ranger ? try(var.ranger_addon_context.ranger_usersync_password, null) : null
      ranger_keyadmin_password = var.enable_ranger ? try(var.ranger_addon_context.ranger_keyadmin_password, null) : null

      ranger_db_host_name     = var.enable_ranger ? try(var.ranger_addon_context.ranger_db_host_name, null) : null
      ranger_db_name          = var.enable_ranger ? try(var.ranger_addon_context.ranger_db_name, null) : null
      ranger_db_user_name     = var.enable_ranger ? try(var.ranger_addon_context.ranger_db_user_name, null) : null
      ranger_db_password      = var.enable_ranger ? try(var.ranger_addon_context.ranger_db_password, null) : null
      ranger_root_user_name   = var.enable_ranger ? try(var.ranger_addon_context.ranger_root_user_name, null) : null
      ranger_root_db_password = var.enable_ranger ? try(var.ranger_addon_context.ranger_root_db_password, null) : null
      ranger_datasources      = var.enable_ranger ? try(var.ranger_addon_context.ranger_datasources, null) : null

      ranger_node_affinity_key   = var.enable_ranger ? try(var.ranger_addon_context.ranger_node_affinity_key, "apps") : null
      ranger_node_affinity_value = var.enable_ranger ? try(var.ranger_addon_context.ranger_node_affinity_value, null) : null
      ranger_namespace           = var.enable_ranger ? try(var.ranger_addon_context.ranger_namespace, "apache-ranger") : null
    }
  )

  superset_addon_context = merge(
    local.addon_context, {
      alb_ssl_cert_arn             = var.enable_superset ? try(var.superset_addon_context.alb_ssl_cert_arn, null) : null
      alb_subnets                  = var.enable_superset ? try(var.superset_addon_context.alb_subnets, null) : null
      alb_security_groups          = var.enable_superset ? try(var.superset_addon_context.alb_security_groups, null) : null
      superset_node_affinity_key   = var.enable_superset ? try(var.superset_addon_context.superset_node_affinity_key, null) : null
      superset_node_affinity_value = var.enable_superset ? try(var.superset_addon_context.superset_node_affinity_value, null) : null
      superset_db_host_name        = var.enable_superset ? try(var.superset_addon_context.superset_db_host_name, null) : null
      superset_db_user_name        = var.enable_superset ? try(var.superset_addon_context.superset_db_user_name, null) : null
      superset_db_name             = var.enable_superset ? try(var.superset_addon_context.superset_db_name, null) : null
      superset_db_password         = var.enable_superset ? try(var.superset_addon_context.superset_db_password, null) : null
      superset_datasources         = var.enable_superset ? try(var.superset_addon_context.superset_datasources, null) : null
      okta_client_id               = var.enable_superset ? try(var.superset_addon_context.okta_client_id, null) : null
      okta_client_secret           = var.enable_superset ? try(var.superset_addon_context.okta_client_secret, null) : null
      okta_base_url                = var.enable_superset ? try(var.superset_addon_context.okta_base_url, null) : null
      project_name                 = var.enable_superset ? try(var.superset_addon_context.project_name, null) : null
      auth_role_admin              = var.enable_superset ? try(var.superset_addon_context.auth_role_admin, null) : null
      auth_role_readonly           = var.enable_superset ? try(var.superset_addon_context.auth_role_readonly, null) : null
      secret_key                   = var.enable_superset ? try(var.superset_addon_context.secret_key, null) : null
      superset_hostname            = var.enable_superset ? try(var.superset_addon_context.superset_hostname, null) : null
      superset_namespace           = var.enable_superset ? try(var.superset_addon_context.superset_namespace, "apache-superset") : null
      superset_ingress_enable      = var.enable_superset ? try(var.superset_addon_context.superset_ingress_enable, "true") : null
      superset_service_role_arn    = var.enable_superset ? try(var.superset_addon_context.superset_service_role_arn, null) : null
    }
  )

  keda_addon_context = merge(
    local.addon_context, {
      keda_service_acount_role_arn = var.enable_keda ? var.keda_addon_context.keda_service_acount_role_arn : null
    }
  )

  starburst_insights_agent_addon_context = merge(
    local.addon_context, {
      starburst_insights_db_host_name = var.enable_starburst_insights_agent ? try(var.starburst_insights_agent_addon_context.starburst_insights_db_host_name, null) : null
      starburst_insights_db_user_name = var.enable_starburst_insights_agent ? try(var.starburst_insights_agent_addon_context.starburst_insights_db_user_name, null) : null
      starburst_insights_db_name      = var.enable_starburst_insights_agent ? try(var.starburst_insights_agent_addon_context.starburst_insights_db_name, null) : null
      starburst_insights_db_password  = var.enable_starburst_insights_agent ? try(var.starburst_insights_agent_addon_context.starburst_insights_db_password, null) : null
    }
  )

  checkly_agent_addon_context = merge(
    local.addon_context, {
      checkly_replica_count       = var.enable_checkly_agent ? try(var.checkly_agent_addon_context.checkly_replica_count, 1) : null
      checkly_node_affinity_key   = var.enable_checkly_agent ? try(var.checkly_agent_addon_context.checkly_node_affinity_key, "apps") : null
      checkly_node_affinity_value = var.enable_checkly_agent ? try(var.checkly_agent_addon_context.checkly_node_affinity_value, "monitoring") : null
    }
  )
}
