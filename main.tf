provider "aws" {
    region = "us-east-1"
  
}

resource "aws_instance" "one" {
    count = 4
    ami ="ami-0ecb62995f68bb549"
    instance_type="t3.micro"
    key_name= "amazonKeyPair"
    vpc_security_group_ids=["sg-0761223e03a02e11e"]
    tags={
        Name = var.instance_names[count.index]
    }
  
}

variable "instance_names"{
    default = ["jenkins","tomcat-1","tomcat-2","Monitoring-server"]
}