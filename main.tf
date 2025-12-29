# ВМ1 (NGINX)
resource "yandex_compute_instance" "vm-1" {
  name        = "vm-nginx"
  platform_id = "standard-v1"
  zone        = var.zone_a

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd80mrhj8fl2oe87o4e1"
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-a.id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file("~/.ssh/terraform_key.pub")}"
    user-data = <<EOF
#!/bin/bash
apt-get update
apt-get install -y nginx
echo "Welcome to Nginx!" > /var/www/html/index.nginx-debian.html
service nginx start
EOF
  }
}

# ВМ 2 (APACHE)
resource "yandex_compute_instance" "vm-2" {
  name        = "vm-apache"
  platform_id = "standard-v1"
  zone        = var.zone_b

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd80mrhj8fl2oe87o4e1"
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet-b.id
    nat       = true
  }

  metadata = {
    ssh-keys = "ubuntu:${file("~/.ssh/terraform_key.pub")}"
    user-data = <<EOF
#!/bin/bash
apt-get update
apt-get install -y apache2
echo "Welcome to Apache!" > /var/www/html/index.html
service apache2 start
EOF
  }
}