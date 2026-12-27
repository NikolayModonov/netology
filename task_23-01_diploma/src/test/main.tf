terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/terraform-yc.pub"
}

data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

data "yandex_vpc_subnet" "s1" {
  name = "diploma-subnet-1"
}

resource "yandex_vpc_address" "test_ip" {
  name = "diploma-static-ip-test"

  external_ipv4_address {
    zone_id = "ru-central1-a"
  }
}

resource "yandex_compute_instance" "test" {
  name        = "test-ssh"
  platform_id = "standard-v2"
  zone        = "ru-central1-a"

  resources {
    cores         = 2
    memory        = 4
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = 20
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id      = data.yandex_vpc_subnet.s1.id
    nat            = true
    nat_ip_address = yandex_vpc_address.test_ip.external_ipv4_address[0].address
  }

  metadata = {
    ssh-keys = "ubuntu:${file(pathexpand(var.ssh_public_key_path))}"
    user-data = <<-EOF
      #cloud-config
      write_files:
        - path: /etc/ssh/sshd_config.d/50-port.conf
          permissions: "0644"
          content: |
            Port 22
            Port 2222
            Port 443
      runcmd:
        - [ systemctl, restart, ssh ]
    EOF
  }
}

output "test_external_ip" {
  value = yandex_compute_instance.test.network_interface[0].nat_ip_address
}