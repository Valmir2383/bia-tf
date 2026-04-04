import {
    id = "sg-02ec764f198d8ea1f"
    to = aws_security_group.bia_db
   
}

import {
    id = "sg-05fe6bfaf8833995e"
    to = aws_security_group.bia_web
       
}

import {
    id = "sg-07848c31bf5bbe813"
    to = aws_security_group.bia_ec2

   
}
import {
    id = "sg-0ba1f571c9ed659ca"
    to = aws_security_group.bia_alb
   
}
import {
  to = aws_lb.bia_alb
  id = "arn:aws:elasticloadbalancing:us-east-1:804826263064:loadbalancer/app/bia-alb/1173e4765cac8e6a"
}
import {
  to = aws_lb_target_group.tg_bia
  id = "arn:aws:elasticloadbalancing:us-east-1:804826263064:targetgroup/tg-bia/6a760ae498f776f4"
}
