# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would be configured based on your cloud provider
    # For example, aws, azurerm, google, etc.
  }
}

# Virtual Machine resource
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Output the public IP of the VM
output "vm_public_ip" {
  value = aws_instance.example_vm.public_ip
}