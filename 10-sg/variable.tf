variable "project_name" {
    default = "roboshop"
  
}

variable "environment" {
    default = "dev"
  
}

variable "sg_name" {
    default = [ 
        # database
        "mongodb","mysql","rabbitmq","redis",
        # backend
        "catalogue","user","cart","shipping","payment",
        # frontend
        "frontend",
        # bastion
        "bastion"

        ]
}
