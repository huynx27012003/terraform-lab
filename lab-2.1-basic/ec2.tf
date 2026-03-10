resource "aws_instance" "lab_ec2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  count = var.instance_count
  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.lab_sg.id]
  key_name               = var.key_name

  tags = {
    Name = "lab-ec2-${count.index}"
  }
}
