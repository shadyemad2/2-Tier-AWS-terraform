output "alb_tg_arn" {
    value = aws_lb_target_group.web-tg.arn
}
output "alb_dns_name" {
    value = aws_lb.web-elb.dns_name
  
}