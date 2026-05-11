provider "aws" {
    region = "ap-southeast-1"
    profile = "megasmart"
}

resource "aws_lightsail_instance" "terraform-demo" {
    name = "terraform-demo"
    availability_zone = "ap-southeast-1a"
    blueprint_id = "ubuntu_22_04"
    bundle_id = "small_3_0"
}

resource "aws_lightsail_instance_public_ports" "terraform-demo" {
    instance_name = aws_lightsail_instance.terraform-demo.name
    port_info {
        protocol = "tcp"
        from_port = 3001
        to_port = 3001
    }

    depends_on = [aws_lightsail_instance.terraform-demo]
}