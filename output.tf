# vm public ip
output "public_ip_vm" {
    value = aws_instance.vm1.public_ip
  
}
# vm current state
output "vm_state_info" {
    value = aws_instance.vm1.instance_state
  
}
resource "local_file" "vm_public_ip" {
  filename = "${path.module}/charles_vm_public_ip.txt"

  content = "This is the public ip ${aws_instance.vm1.public_ip}"
}