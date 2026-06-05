# Copyright 2022 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

resource "aws_security_group" "redis_cart" {
  name        = "${local.cluster_name}-redis-cart"
  description = "Allow Redis traffic from the EKS VPC"
  vpc_id      = module.vpc.vpc_id

  ingress {
    description = "Redis from EKS VPC"
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  count = var.elasticache ? 1 : 0

  tags = local.tags
}

resource "aws_elasticache_subnet_group" "redis_cart" {
  name       = "${local.cluster_name}-redis-cart"
  subnet_ids = module.vpc.private_subnets

  count = var.elasticache ? 1 : 0

  tags = local.tags
}

resource "aws_elasticache_cluster" "redis_cart" {
  cluster_id           = "${local.cluster_name}-redis-cart"
  engine               = "redis"
  engine_version       = "7.0"
  node_type            = var.elasticache_node_type
  num_cache_nodes      = 1
  parameter_group_name = "default.redis7"
  port                 = 6379
  subnet_group_name    = aws_elasticache_subnet_group.redis_cart[0].name
  security_group_ids   = [aws_security_group.redis_cart[0].id]

  count = var.elasticache ? 1 : 0

  tags = local.tags
}

resource "null_resource" "kustomization_update" {
  triggers = {
    redis_endpoint = var.elasticache ? "${aws_elasticache_cluster.redis_cart[0].cache_nodes[0].address}:${aws_elasticache_cluster.redis_cart[0].cache_nodes[0].port}" : ""
  }

  provisioner "local-exec" {
    interpreter = ["bash", "-exc"]
    command     = <<-EOT
    kustomize edit add component components/memorystore || true
    sed -i "s/REDIS_CONNECTION_STRING/${self.triggers.redis_endpoint}/g" ../kustomize/components/memorystore/kustomization.yaml
    EOT
    working_dir = "../kustomize"
  }

  count = var.elasticache ? 1 : 0

  depends_on = [
    aws_elasticache_cluster.redis_cart
  ]
}
