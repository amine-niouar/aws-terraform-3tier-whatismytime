resource "aws_lb_target_group" "app_tg" {
  name     = "time-app-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main_vpc.id

  health_check {
    path                = "/"        
    port                = "80"      
    healthy_threshold   = 3
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 10
  }
}

resource "aws_lb" "app_lb" {
  name               = "time-app-alb"
  internal           = false  
  load_balancer_type = "application"
  
  
  security_groups    = [aws_security_group.lb_sg.id]

  
  subnets = [
    aws_subnet.subnet1.id,
    aws_subnet.subnet2.id,
    aws_subnet.subnet3.id
  ]
}

resource "aws_lb_listener" "front_end" {
  load_balancer_arn = aws_lb.app_lb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app_tg.arn 
  }
}

resource "aws_autoscaling_group" "app_asg" {
  name                = "time-app-asg"
  
  vpc_zone_identifier = [
    aws_subnet.private_subnet1.id,
    aws_subnet.private_subnet2.id,
    aws_subnet.private_subnet3.id
  ]
  
  target_group_arns = [aws_lb_target_group.app_tg.arn]

  min_size         = 2 
  max_size         = 6
  desired_capacity = 4

  launch_template {
    id      = aws_launch_template.time_launch_template.id
    version = "$Latest"
  }
}