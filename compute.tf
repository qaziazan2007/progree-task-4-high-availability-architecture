# EC2 Launch Template
resource "aws_launch_template" "app" {
  name_prefix   = "Task4-App-"
  image_id      = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  vpc_security_group_ids = [
    aws_security_group.ec2.id
  ]

  monitoring {
    enabled = true
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "Task4-Application-Server"
    }
  }
}
# Application Load Balancer
resource "aws_lb" "app" {
  name               = "task4-application-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.alb.id
  ]

  subnets = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]

  tags = {
    Name = "Task4-Application-Load-Balancer"
  }
}

# Target Group
resource "aws_lb_target_group" "app" {
  name     = "task4-app-targets"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    healthy_threshold   = 2
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
  }
}

# Load Balancer Listener
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}
# Auto Scaling Group
resource "aws_autoscaling_group" "app" {
  name                = "Task4-Application-ASG"
  min_size            = 2
  desired_capacity    = 2
  max_size            = 4

  vpc_zone_identifier = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]

  target_group_arns = [
    aws_lb_target_group.app.arn
  ]

  health_check_type = "ELB"

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "Task4-Auto-Scaled-Instance"
    propagate_at_launch = true
  }
}

# CPU-Based Target Tracking Scaling Policy
resource "aws_autoscaling_policy" "cpu_scaling" {
  name                   = "Task4-CPU-Scaling-Policy"
  policy_type            = "TargetTrackingScaling"
  autoscaling_group_name = aws_autoscaling_group.app.name

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 60.0
  }
}