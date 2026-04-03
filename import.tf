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