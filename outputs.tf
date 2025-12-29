output "lb_ip" {
  value = tolist(tolist(yandex_lb_network_load_balancer.lb.listener).0.external_address_spec).0.address
}
output "vm1_ip" {
  value = yandex_compute_instance.vm-1.network_interface.0.nat_ip_address
}
output "vm2_ip" {
  value = yandex_compute_instance.vm-2.network_interface.0.nat_ip_address
}