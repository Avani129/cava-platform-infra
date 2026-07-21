// Copyright Amazon.com, Inc. or its affiliates. All Rights Reserved.
// SPDX-License-Identifier: MIT-0

locals {
  environment = "dev"
  env_prefix  = "${var.resource_prefix}-${local.environment}"

  platform_repo_url = "https://github.com/Avani129/cava-platform-gitops.git"
  workload_repo_url = "https://github.com/Avani129/cava-platform-gitops.git"
}

module "cluster_development" {
  source                         = "../../modules/platform_cluster"
  aws_region                     = var.aws_region
  environment                    = local.environment
  argo_cd_idc_instance_arn       = var.argo_cd_idc_instance_arn
  argo_cd_idc_region             = var.argo_cd_idc_region
  argo_cd_idc_groups             = var.argo_cd_idc_groups
  network_flow_monitor_scope_arn = var.network_flow_monitor_scope_arn
  public_access_cidrs            = var.public_access_cidrs
}

module "platform_cluster_bootstrap" {
  source = "../../modules/platform_cluster_bootstrap"

  cluster_name = module.cluster_development.cluster_name
  cluster_arn  = module.cluster_development.cluster_arn
  environment  = local.environment

  platform_repo_url      = local.platform_repo_url
  platform_repo_path     = "platform/"
  platform_repo_revision = "main"

  workload_repo_url      = local.workload_repo_url
  workload_repo_path     = "workloads/"
  workload_repo_revision = "main"
}
