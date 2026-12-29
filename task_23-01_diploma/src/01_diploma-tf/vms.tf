locals {
  k8s_nodes = {
    node-1 = { zone = "ru-central1-a", subnet_id = yandex_vpc_subnet.s1.id, ip = "10.10.1.10" }
    node-2 = { zone = "ru-central1-e", subnet_id = yandex_vpc_subnet.s2.id, ip = "10.10.2.10" }
    node-3 = { zone = "ru-central1-d", subnet_id = yandex_vpc_subnet.s3.id, ip = "10.10.3.10" }
  }

  user_data_node = <<USERDATA
#cloud-config
chpasswd:
  list: |
    ubuntu:${var.node_password}
  expire: false
ssh_pwauth: false
write_files:
  - path: /etc/ssh/sshd_config.d/90-password-internal.conf
    permissions: "0644"
    content: |
      Match Address 10.10.0.0/16
          PasswordAuthentication yes
USERDATA

  user_data_node1 = <<USERDATA
#cloud-config
chpasswd:
  list: |
    ubuntu:${var.node_password}
  expire: false
ssh_pwauth: false
write_files:
  - path: /etc/ssh/sshd_config.d/90-password-internal.conf
    permissions: "0644"
    content: |
      Match Address 10.10.0.0/16
          PasswordAuthentication yes
  - path: /opt/stage2/inventory/mycluster/hosts.yaml
    permissions: "0644"
    content: |
      all:
        hosts:
          node-1:
            ansible_host: 10.10.1.10
            ip: 10.10.1.10
            ansible_user: ubuntu
            ansible_ssh_pass: '${var.node_password}'
            ansible_ssh_common_args: '-o StrictHostKeyChecking=accept-new'
          node-2:
            ansible_host: 10.10.2.10
            ip: 10.10.2.10
            ansible_user: ubuntu
            ansible_ssh_pass: '${var.node_password}'
            ansible_ssh_common_args: '-o StrictHostKeyChecking=accept-new'
          node-3:
            ansible_host: 10.10.3.10
            ip: 10.10.3.10
            ansible_user: ubuntu
            ansible_ssh_pass: '${var.node_password}'
            ansible_ssh_common_args: '-o StrictHostKeyChecking=accept-new'
        children:
          kube_control_plane:
            hosts:
              node-1:
          etcd:
            hosts:
              node-1:
          kube_node:
            hosts:
              node-1:
              node-2:
              node-3:
          k8s_cluster:
            children:
              kube_control_plane:
              kube_node:
  - path: /opt/stage2/inventory/mycluster/group_vars/k8s_cluster/k8s-cluster.yml
    permissions: "0644"
    content: |
      supplementary_addresses_in_ssl_keys:
        - ${yandex_vpc_address.static_ip["node-1"].external_ipv4_address[0].address}
      helm_enabled: true
      ingress_nginx_enabled: true
      ingress_nginx_host_network: true
  - path: /opt/stage2/stage2.sh
    permissions: "0755"
    content: |
      #!/usr/bin/env bash
      LOGDIR=/var/log/stage2
      exec > >(tee -a $LOGDIR/bootstrap.log) 2>&1
      step()  { echo "=== [$(date -u '+%F %T')] STEP: $1 ==="; }
      ok()    { echo "=== [$(date -u '+%F %T')] OK:   $1 ==="; }
      fail()  { echo "=== [$(date -u '+%F %T')] FAIL: $1 ==="; }
      echo "=== $(date -u '+%F %T') stage2 start ==="

      step "1 restart sshd (enable password auth from 10.10.0.0/16)"
      sudo systemctl restart ssh && st_ssh=OK || st_ssh=FAIL
      [ "$st_ssh" = OK ] && ok "sshd restart" || fail "sshd restart"

      step "2 apt-get update"
      st_update=FAIL
      for i in 1 2 3; do
        sudo apt-get update && st_update=OK && break
        sleep 10
      done
      [ "$st_update" = OK ] && ok "apt update" || fail "apt update"

      step "3 apt-get install packages"
      st_pkgs=FAIL
      for i in 1 2 3; do
        sudo apt-get install -y python3-venv python3-pip git curl sshpass && st_pkgs=OK && break
        sleep 10
      done
      [ "$st_pkgs" = OK ] && ok "packages" || fail "packages"

      step "4 git clone kubespray v2.26.0"
      git clone --depth 1 --branch v2.26.0 https://github.com/kubernetes-sigs/kubespray.git ~/kubespray && st_clone=OK || st_clone=FAIL
      [ "$st_clone" = OK ] && ok "clone" || fail "clone"

      step "5 copy inventory"
      if [ "$st_clone" = OK ]; then
        cp -r /opt/stage2/inventory/mycluster ~/kubespray/inventory/ && st_inv=OK || st_inv=FAIL
        [ "$st_inv" = OK ] && ok "inventory" || fail "inventory"
      else
        st_inv=SKIPPED
        echo "skipped (no clone)"
      fi

      step "6 venv and pip install"
      if [ "$st_inv" = OK ]; then
        python3 -m venv ~/kubespray-venv
        ~/kubespray-venv/bin/pip install -r ~/kubespray/requirements.txt ruamel.yaml > $LOGDIR/pip.log 2>&1 && st_pip=OK || st_pip=FAIL
        [ "$st_pip" = OK ] && ok "pip" || fail "pip (see pip.log)"
      else
        st_pip=SKIPPED
        echo "skipped"
      fi

      step "7 wait for all nodes pingable"
      if [ "$st_pip" = OK ]; then
        cd ~/kubespray
        st_ping=FAIL
        for i in $(seq 1 30); do
          if ~/kubespray-venv/bin/ansible all -i inventory/mycluster/hosts.yaml -m ping >> $LOGDIR/ping.log 2>&1; then
            st_ping=OK
            echo "nodes pingable (try $i)"
            break
          fi
          sleep 15
        done
        [ "$st_ping" = OK ] && ok "nodes ping" || fail "nodes ping (see ping.log)"
      else
        st_ping=SKIPPED
        echo "skipped"
      fi

      step "8 cluster.yml"
      if [ "$st_ping" = OK ]; then
        ~/kubespray-venv/bin/ansible-playbook -i inventory/mycluster/hosts.yaml -b cluster.yml > $LOGDIR/cluster.log 2>&1 && st_cluster=OK || st_cluster=FAIL
        grep -A 4 'PLAY RECAP' $LOGDIR/cluster.log
        if [ "$st_cluster" = OK ] && [ "$(grep -A 6 'PLAY RECAP' $LOGDIR/cluster.log | grep -cE '^node-[0-9]')" -eq 3 ]; then
          ok "cluster.yml"
        else
          st_cluster=FAIL
          fail "cluster.yml (see cluster.log)"
        fi      
      else
        st_cluster=SKIPPED
        echo "skipped"
      fi

      step "9 kubeconfig and kubectl"
      if [ "$st_cluster" = OK ]; then
        mkdir -p ~/.kube
        sudo cp /etc/kubernetes/admin.conf ~/.kube/config
        sudo chown ubuntu:ubuntu ~/.kube/config
        curl -sLO https://dl.k8s.io/release/v1.31.4/bin/linux/amd64/kubectl
        chmod +x kubectl && sudo mv kubectl /usr/local/bin/kubectl
        kubectl get nodes -o wide > $LOGDIR/verify.log 2>&1
        kubectl get pods -A >> $LOGDIR/verify.log 2>&1
        if [ -s ~/.kube/config ] && [ "$(kubectl get nodes --no-headers 2>/dev/null | grep -c ' Ready')" -eq 3 ]; then
          base64 -w0 ~/.kube/config > $LOGDIR/kubeconfig_b64.txt
          st_kube=OK
          ok "kubeconfig prepared"
        else
          st_kube=FAIL
          fail "nodes not Ready or kubeconfig missing (see verify.log)"
        fi
      else
        st_kube=SKIPPED
        echo "skipped"
      fi

      {
        echo "restart_sshd=$st_ssh"
        echo "apt_update=$st_update"
        echo "packages=$st_pkgs"
        echo "clone=$st_clone"
        echo "inventory=$st_inv"
        echo "pip=$st_pip"
        echo "nodes_ping=$st_ping"
        echo "cluster=$st_cluster"
        echo "kubeconfig=$st_kube"
      } > $LOGDIR/summary.log
      cat $LOGDIR/summary.log
      echo "=== $(date -u '+%F %T') stage2 done ==="
      echo "=== $(date -u '+%F %T') VM will shut down in 5 seconds ==="
      sleep 5
      sudo shutdown -h now
runcmd:
  - mkdir -p /var/log/stage2
  - chown ubuntu:ubuntu /var/log/stage2
  - "sudo -u ubuntu -H sh -c 'nohup bash /opt/stage2/stage2.sh > /var/log/stage2/nohup.log 2>&1 &'"
USERDATA
}

resource "yandex_vpc_address" "static_ip" {
  for_each = local.k8s_nodes
  name     = "diploma-static-ip-${each.key}"

  external_ipv4_address {
    zone_id = each.value.zone
  }
}

resource "yandex_compute_instance" "k8s_node" {
  for_each = local.k8s_nodes

  name        = each.key
  platform_id = "standard-v2"
  zone        = each.value.zone

  resources {
    cores         = 4
    memory        = 8
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = 50
      type     = "network-ssd"
    }
  }

  network_interface {
    subnet_id      = each.value.subnet_id
    nat            = true
    nat_ip_address = yandex_vpc_address.static_ip[each.key].external_ipv4_address[0].address
    ip_address     = each.value.ip
  }

  metadata = {
    ssh-keys  = "ubuntu:${file(pathexpand(var.ssh_public_key_path))}"
    user-data = each.key == "node-1" ? local.user_data_node1 : local.user_data_node
  }
}