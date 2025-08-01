resource "aws_security_group" "ecs_sg" {
  name        = "allow-access-from-alb"
  description = "Allow Http trafic from ALB"
  vpc_id      = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_alb_trafic" {
  security_group_id = aws_security_group.ecs_sg.id
  from_port         = 8503
  ip_protocol       = "tcp"
  to_port           = 8503

  referenced_security_group_id = aws_security_group.alb_sg.id
}

resource "aws_vpc_security_group_egress_rule" "allow_ecs_out_ipv4" {
  security_group_id = aws_security_group.ecs_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
