resource "aws_lb" "bia_alb" {
  name               = "bia-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.bia_alb.id]
  subnets            = [local.subnet_zone_a, local.subnet_zone_b, local.subnet_zone_c]
}

resource "aws_lb_target_group" "tg_bia" {
  name     = "tg-bia"
  port     = 80
  protocol = "HTTP"
  vpc_id   = local.vpc_id

  health_check {
    path                = "/"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 5
    unhealthy_threshold = 2
    matcher             = "200"
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.bia_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type = "redirect"
    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.bia_alb.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = "arn:aws:acm:us-east-1:804826263064:certificate/efb1be37-76ad-40a2-8575-8f7435cf490b"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg_bia.arn
  }
}
