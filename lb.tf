resource "yandex_lb_target_group" "web_servers" {
  name = "web-servers-target-group"

  target {
    subnet_id = yandex_compute_instance.vm-1.network_interface.0.subnet_id
    address   = yandex_compute_instance.vm-1.network_interface.0.ip_address
  }

  target {
    subnet_id = yandex_compute_instance.vm-2.network_interface.0.subnet_id
    address   = yandex_compute_instance.vm-2.network_interface.0.ip_address
  }
}

resource "yandex_lb_network_load_balancer" "lb" {
  name = "my-load-balancer"

  listener {
    name = "my-listener"
    port = 80
    external_address_spec {
      ip_version = "ipv4"
    }
  }

  attached_target_group {
    target_group_id = yandex_lb_target_group.web_servers.id

    healthcheck {
      name = "http"
      http_options {
        port = 80
        path = "/"
      }
    }
  }
}