locals {
        common_name_suffix = "${var.project}-${var.environment}"

     # ami_id = data.aws_ami.joindevops.id
      backend_subnet_id = split("," , data.aws_ssm_parameter.backend_subnet_ids.value)[0]
      backend_subnet_ids = split("," , data.aws_ssm_parameter.backend_subnet_ids.value)
      sg_id = data.aws_ssm_parameter.sg_id.value
      backend_sg_id = data.aws_ssm_parameter.backend_sg_id.value
      vpc_id = data.aws_ssm_parameter.vpc_id.value
      backend_alb_listener_arn = data.aws_ssm_parameter.backend_alb_listener_arn.value
     host_context ="${var.component}" == "frontend" ? "${var.project}-${var.environment}.${var.domain_name}" : "${var.component}.backend-alb-${var.environment}.${var.domain_name}"


      azs = data.aws_availability_zones.available.names[0]

      ami_id = data.aws_ami.joindevops.id
      common_tags = {
          Project     = "3-tier-web-app"
          Environment = "dev"
          ManagedBy   = "Terraform"
          Owner       = "platform-team"
     }
}

