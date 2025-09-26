variable "region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "app_name" {
  type        = string
  description = "App/Service name"
  default     = "d387-app"
}

variable "container_image" {
  type        = string
  description = "Full image name from Docker Hub "
  # Set this to your pushed image
   default     = "sergeservice/d387-sanaba1:v2025-09-24-2"
}

variable "container_port" {
  type        = number
  description = "Container port exposed by your Spring Boot app"
  default     = 8080
}

variable "desired_count" {
  type        = number
  description = "Number of ECS tasks"
  default     = 1
}

variable "cpu" {
  type        = number
  description = "Fargate CPU units (256=0.25vCPU, 512=0.5vCPU, 1024=1vCPU)"
  default     = 512
}

variable "memory" {
  type        = number
  description = "Fargate memory (in MiB). Valid combos with cpu."
  default     = 1024
}

variable "health_check_path" {
  type        = string
  description = "ALB health check path"
  default     = "/"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}
