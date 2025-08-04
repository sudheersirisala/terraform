resource "aws_eks_cluster" "main" {
  name     = var.name
  role_arn = var.cluster_service_role_arn
  version  = var.cluster_version
  bootstrap_self_managed_addons = false

  vpc_config {
    subnet_ids              = var.subnet_ids
    endpoint_private_access = var.cluster_endpoint_private_access
    endpoint_public_access  = var.cluster_endpoint_public_access
    public_access_cidrs     = var.cluster_endpoint_public_access_cidrs
    security_group_ids      = [var.cluster_security_group_id]
  }

  kubernetes_network_config {
    service_ipv4_cidr = var.cluster_service_ipv4_cidr

    elastic_load_balancing {
      enabled = var.enable_auto_mode
    }
  }

  storage_config {
    block_storage {
      enabled = var.enable_auto_mode
    }
  }

  compute_config {
    enabled       = var.enable_auto_mode
    node_pools    = var.enable_auto_mode ? ["general-purpose"] : []
    node_role_arn = var.enable_auto_mode ? var.node_group_role_arn : null
  }
  access_config {
    authentication_mode = var.enable_auto_mode ? "API_AND_CONFIG_MAP" : null
  }

  enabled_cluster_log_types = ["api", "audit", "authenticator", "controllerManager", "scheduler"]

  depends_on = [
    var.cluster_service_role_arn,
  ]

  tags = merge(var.tags, {
    Name = var.name
    Type = "eks-cluster"
  })
}
