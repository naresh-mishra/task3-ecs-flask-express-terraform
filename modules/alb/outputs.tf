output "alb_dns" {
  value = aws_lb.app.dns_name
}

output "flask_tg_arn" {
  value = aws_lb_target_group.flask.arn
}

output "express_tg_arn" {
  value = aws_lb_target_group.express.arn
}