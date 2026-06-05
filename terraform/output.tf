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

output "cluster_region" {
  description = "AWS Region of the EKS cluster."
  value       = var.aws_region
}

output "cluster_name" {
  description = "Name of the EKS cluster."
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "Endpoint for the EKS control plane."
  value       = module.eks.cluster_endpoint
}

output "kubeconfig_command" {
  description = "Command to configure kubectl for this cluster."
  value       = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.aws_region}"
}

output "frontend_hostname_command" {
  description = "Command to retrieve the AWS load balancer hostname for the frontend."
  value       = "kubectl get service frontend-external -n ${var.namespace} -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'"
}

output "elasticache_endpoint" {
  description = "ElastiCache Redis endpoint used by cartservice when elasticache is enabled."
  value       = var.elasticache ? "${aws_elasticache_cluster.redis_cart[0].cache_nodes[0].address}:${aws_elasticache_cluster.redis_cart[0].cache_nodes[0].port}" : null
}
