output "alb_sg_id" {
    value = aws_security_group.alb-sg.id
}

output "web_tier_sg_id" {
    value = aws_security_group.web-tier-sg.id
}
output "database_sg_id" {
    value = aws_security_group.database-sg.id
}