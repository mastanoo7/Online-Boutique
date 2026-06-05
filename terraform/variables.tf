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

variable "aws_region" {
  type        = string
  description = "AWS Region where the EKS cluster and supporting resources will be created."
  default     = "us-east-1"
}

variable "name" {
  type        = string
  description = "Name given to the new EKS cluster."
  default     = "online-boutique"
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for the EKS control plane."
  default     = "1.30"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC that hosts the EKS cluster."
  default     = "10.0.0.0/16"
}

variable "az_count" {
  type        = number
  description = "Number of availability zones to use for public and private subnets."
  default     = 3
}

variable "node_instance_types" {
  type        = list(string)
  description = "EC2 instance types for the EKS managed node group."
  default     = ["t3.large"]
}

variable "node_min_size" {
  type        = number
  description = "Minimum number of worker nodes."
  default     = 2
}

variable "node_max_size" {
  type        = number
  description = "Maximum number of worker nodes."
  default     = 4
}

variable "node_desired_size" {
  type        = number
  description = "Desired number of worker nodes."
  default     = 3
}

variable "namespace" {
  type        = string
  description = "Kubernetes namespace in which the Online Boutique resources are deployed."
  default     = "default"
}

variable "filepath_manifest" {
  type        = string
  description = "Path to Online Boutique's Kubernetes resources, written using Kustomize."
  default     = "../kustomize/"
}

variable "deploy_application" {
  type        = bool
  description = "If true, Terraform applies the Kubernetes manifests after creating the EKS cluster. Build and push images to ECR before enabling this."
  default     = false
}

variable "elasticache" {
  type        = bool
  description = "If true, Online Boutique's in-cluster Redis cache is replaced with Amazon ElastiCache for Redis."
  default     = false
}

variable "elasticache_node_type" {
  type        = string
  description = "ElastiCache node type used when elasticache is enabled."
  default     = "cache.t4g.micro"
}
