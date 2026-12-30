output "alb_arn"      { value = module.alb.alb_arn }
output "alb_dns_name" { value = module.alb.alb_dns_name }
output "alb_sg_id"    { value = module.alb_sg.sg_id }

output "target_group_arns" { value = module.alb.target_group_arns }

# ---------------------------------------------------------------
# Your environment can then access individual target groups arns:
# ---------------------------------------------------------------
# module.alb.target_group_arns["cart"]
# module.alb.target_group_arns["catalogue"]
# module.alb.target_group_arns["user"]
# module.alb.target_group_arns["payment"]
# module.alb.target_group_arns["shipping"]
