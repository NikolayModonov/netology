# Дипломный практикум в Yandex.Cloud

Цель: подготовить облачную инфраструктуру, развернуть Kubernetes кластер,
установить систему мониторинга, настроить CI/CD для тестового приложения.

Этапы:

1. [Облачная инфраструктура (Terraform)](#этап-1-облачная-инфраструктура)
2. [Kubernetes кластер (Kubespray + Ansible)](#этап-2-kubernetes-кластер)
3. [Тестовое приложение (nginx + Docker)](#этап-3-тестовое-приложение)
4. [Мониторинг и деплой приложения (kube-prometheus-stack)](#этап-4-мониторинг-и-деплой-приложения-kube-prometheus-stack)
5. [CI/CD (GitHub Actions)](#этап-5-cicd-github-actions)
6. [Ссылки и ресурсы](#ссылки-и-ресурсы)


Репозитории проекта:

- diploma-tf - Terraform-инфраструктура
- diploma-ansible - Kubespray-конфиг и inventory
- diploma-app - тестовое приложение и Dockerfile
- diploma-k8s - манифесты и helm-чарты кластера


## Этап 1. Облачная инфраструктура

Задача этапа: подготовить инфраструктуру Яндекс Облака через Terraform - apply 
поднимает всё с нуля, destroy сносит всё без ручных действий, state хранится в 
S3-бакете.

Выполнено:

1. Создан вручную SA diploma-sa с правами на фолдере (editor, storage.admin, 
  vpc.admin, compute.admin, load-balancer.admin, kms.keys.encrypterDecrypter, 
  iam.serviceAccounts.admin), для него создан JSON-ключ. SA и бакет выведены 
  из-под управления Terraform, чтобы destroy не трогал backend.
2. Создан S3-бакет nikolay-modonov-diploma-tf-state с версионированием. В 
  Terraform настроен backend s3 с блокировкой use_lockfile = true (YDB не 
  используется).
3. Написана конфигурация Terraform: VPC diploma-net, подсети 
  diploma-subnet-1/2/3 в зонах ru-central1-a/e/d, три ВМ node-1/2/3 
  (standard-v2, 4 CPU / 8 GB, core_fraction 20, network-ssd 50 GB, 
  Ubuntu 22.04) - по одной ВМ  в каждой зоне. 
   Креды провайдера берутся из переменных окружения, секреты в код и 
   репозиторий не попадают.
4. terraform init - backend S3 инициализирован.
   terraform apply - создано 7 ресурсов, outputs с публичными и приватными IP 
   нод и id сети и подсетей.
5. Проверка yc vpc subnet list и yc compute instance list - три ВМ RUNNING в 
  зонах a/e/d.
6. terraform destroy - уничтожено 7 ресурсов без ручных действий.

Скриншоты:

- terraform init, успешная инициализация backend S3

  ![23-01_1_tf_init](img/23-01_1_tf_init.png)
  

- terraform apply, создано 7 ресурсов, outputs с IP нод

  ![23-01_1_tf_apply](img/23-01_1_tf_apply.png)
  

- yc vpc subnet list и yc compute instance list, подсети и три ВМ RUNNING 
  в зонах a/e/d

  ![23-01_1_yc_resources](img/23-01_1_yc_resources.png) 
  

- diploma.tfstate в S3-бакете (state хранится в Яндекс Облаке)

  ![23-01_1_state_bucket](img/23-01_1_state_bucket.png) 
  

- terraform destroy, 7 ресурсов уничтожены без ручных шагов

  ![23-01_1_tf_destroy](img/23-01_1_tf_destroy.png) 
  


## Этап 2. Kubernetes кластер

Задача этапа: развернуть самостоятельный Kubernetes кластер на трёх ВМ из 
этапа 1 через Kubespray (Ansible), 1 control-plane + 2 worker, CNI calico.

Выполнено:

1. На node-1 установлен Ansible-стек для Kubespray: python3-venv, pip, git, 
  клон Kubespray v2.26.0, venv ~/kubespray-venv, зависимости из 
  requirements.txt + ruamel.yaml.
2. На node-1 скопирован приватный ssh-ключ - доступ с node-1 на node-2/3 по 
  приватным IP.
3. Inventory inventory/mycluster/hosts.yaml написан вручную (inventory_builder 
  не использовался): 3 ноды, node-1 в группах kube_control_plane и etcd, все 
  три в kube_node.
4. ansible all -m ping - доступность всех трёх нод, 3 SUCCESS.
5. ansible-playbook cluster.yml - развёртывание кластера, PLAY RECAP: у всех 
  нод failed=0 unreachable=0.
6. kubeconfig взят с node-1 (/etc/kubernetes/admin.conf), на node-1 
  установлены kubectl и helm.
7. Критерий: kubectl get nodes - 3 ноды Ready (v1.30.4, containerd), 
  kubectl get pods -A - все поды Running, CrashLoopBackOff нет.
8. kubeconfig закодирован в base64 и записан в GitHub Secrets KUBECONFIG_B64 
  репозиториев diploma-k8s и diploma-app (значения секретов в репозитории и 
  отчёте не публикуются).
   Секрет привязан к текущему кластеру и обновляется при каждом его
  пересоздании.

Скриншоты:

- inventory hosts.yaml: 3 ноды с приватными IP, node-1 в kube_control_plane и etcd

  ![23-01_2_inventory_hosts](img/23-01_2_inventory_hosts.jpg) 
  

- ansible all -m ping: 3 ноды SUCCESS, ping: pong

  ![23-01_2_ansible_ping](img/23-01_2_ansible_ping.jpg) 
  

- PLAY RECAP cluster.yml: failed=0 unreachable=0 у всех нод

  ![23-01_2_cluster_recap](img/23-01_2_cluster_recap.png) 
  

- kubectl get nodes -o wide: 3 ноды Ready, v1.30.4, containerd

  ![23-01_2_kubectl_nodes](img/23-01_2_kubectl_nodes.png) 
  

- kubectl get pods -A: все поды Running, CrashLoopBackOff нет

  ![23-01_2_kubectl_pods](img/23-01_2_kubectl_pods.png) 
  

- Secret KUBECONFIG_B64 в репо diploma-k8s (значение скрыто)

  ![23-01_2_secret_diploma-k8s](img/23-01_2_secret_diploma-k8s.png) 
  

- Secret KUBECONFIG_B64 в репо diploma-app (значение скрыто)

  ![23-01_2_secret_diploma-app](img/23-01_2_secret_diploma-app.png) 
  


## Этап 3. Тестовое приложение

Задача этапа: собрать Docker-образ тестового приложения (nginx + статическая 
страница), опубликовать его в DockerHub через CI и проверить, что образ отдаёт 
страницу.

Выполнено:

1. Репозиторий diploma-app: index.html (статическая страница), nginx.conf 
  (listen 80), Dockerfile (FROM nginx:stable-alpine, COPY nginx.conf и 
  index.html в образ).
2. Workflow .github/workflows/build.yml в diploma-app (запуск workflow_dispatch): 
  сборка и публикация образа в DockerHub (build-push-action), тег 
  ${{ secrets.DOCKERHUB_USERNAME }}/diploma-app:latest.
   Креды DockerHub - Secrets DOCKERHUB_USERNAME, DOCKERHUB_TOKEN.
3. Workflow отработал успешно, образ nmodonov/diploma-app:latest опубликован 
  в DockerHub.
4. Критерий "образ отдаёт страницу": docker на нодах отсутствует (в кластере 
  containerd), поэтому проверка выполнена средствами кластера - тестовый под 
  test-app запущен из образа nmodonov/diploma-app:latest (kubectl run, статус 
  Running), на node-1 выполнен kubectl port-forward 8080:80, curl вернул 
  страницу приложения.

Скриншоты:

- curl через kubectl port-forward отдаёт страницу приложения из образа nmodonov/diploma-app:latest

  ![23-01_3_app_page](img/23-01_3_app_page.png) 
  

- GitHub Actions, run build-and-push: сборка и пуш образа, Status: Success

  ![23-01_3_workflow_run](img/23-01_3_workflow_run.png) 
  

- DockerHub: образ nmodonov/diploma-app, тег latest

  ![23-01_3_dockerhub_image](img/23-01_3_dockerhub_image.png) 
  


## Этап 4. Мониторинг и деплой приложения kube-prometheus-stack

Задача этапа: установить kube-prometheus-stack в кластер через helm, задеплоить 
тестовое приложение (Deployment + Service), открыть Grafana и приложение 
наружу через ingress-nginx, настроить CI/CD для Terraform в GitHub Actions 
(plan на PR, apply при merge в main).

Выполнено:

1. В репо diploma-k8s записан Secret KUBECONFIG_B64 - kubeconfig кластера 
  этапа 2. Секрет привязан к текущему кластеру и обновляется при каждом 
  пересоздании.
2. На node-1 добавлен helm repo prometheus-community, kube-prometheus-stack 
  установлен в namespace monitoring (STATUS: deployed). Все поды Running: 
  alertmanager, grafana, kube-state-metrics, operator, node-exporter x3, 
  prometheus.
3. Манифесты приложения app.yaml: Deployment diploma-app (2 реплики, образ 
  nmodonov/diploma-app:latest из этапа 3) и Service diploma-app port 80. 
  Поды Running на node-2 и node-3, эндпоинты :80 живые.
4. Ingress-контроллер - ingress-nginx (hostNetwork, порт 80 воркеров), 
  развёрнут Kubespray на этапе 2. Манифест ingress.yaml: diploma-ingress в 
  default (path /app, rewrite-target /, backend diploma-app:80) и 
  grafana-ingress в monitoring (path /grafana, backend 
  kube-prometheus-stack-grafana:80).
   Нюансы: namespace в metadata grafana-ingress обязателен - бэкенд ищется 
  в namespace самого Ingress (без него 503); rewrite-target: / исправил 404 
  у /app (nginx приложения раздаёт корень, а путь приходил как /app).
5. Grafana настроена на работу по подпути /grafana: файл grafana-values.yaml 
  (grafana.ini: server.domain, root_url http://%(domain)s/grafana, 
  serve_from_sub_path true), helm upgrade -n monitoring --reuse-values -f, 
  rollout прошёл успешно.
6. Манифесты app.yaml, ingress.yaml, grafana-values.yaml запушены в репо 
  diploma-k8s, ветка main.
7. Критерий: из браузера открываются Grafana (страница логина, вход admin, 
  дашборды Kubernetes) и приложение (страница Diploma App) - по IP воркера 
  на порту 80 через ingress-nginx.
8. CI/CD-terraform: в репо diploma-tf запушены в main main.tf, network.tf, 
  vms.tf, variables.tf, outputs.tf, .gitignore; Secrets: YC_SA_KEY, 
  YC_CLOUD_ID, YC_FOLDER_ID, AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, 
  TF_VAR_node_password, SSH_PUBLIC_KEY (YC_ZONE не секрет, прописан в 
  workflow).
9. Workflow .github/workflows/terraform.yml: push в main = apply, PR в 
  main = plan. Провайдер yandex ставится через зеркало 
  terraform-mirror.yandexcloud.net. По ходу исправлено: terraform_version 
  поднята с 1.9.8 до 1.16.6 (use_lockfile в backend s3 появился в TF 1.10); 
  публичный ssh-ключ создаётся на раннере из секрета SSH_PUBLIC_KEY 
  (его читает vms.tf).
10. Ран apply на push в main зелёный: init через зеркало прошёл (провайдер 
  yandex-cloud/yandex v0.272.0), backend s3 с use_lockfile = true поднялся, 
  apply прошёл.


Не выполнено:

1. Проверить ран plan на PR (PR ещё не создавался).
2. Скриншоты пайплайна CI/CD-terraform: зелёный ран apply и PR с планом - 
  нужны для закрытия этапа 4 и критерия этапа 5.

Скриншоты:

- Grafana, дашборд Kubernetes (kube-prometheus-stack)

  ![23-01_4_grafana_dashboard](img/23-01_4_grafana_dashboard.png)

- Страница приложения Diploma App через ingress-nginx

  ![23-01_4_app_page](img/23-01_4_app_page.png)



## Этап 5. CI/CD (GitHub Actions)

На текущий момент, провайдером интернета прервана связь с подсетями Яндекс 
Облака, поэтому завершить этап до 23:59 не удается.


## Ссылки и ресурсы:

- [diploma-k8s - манифесты и helm-чарты кластера](https://github.com/NikolayModonov/diploma-k8s)

- [diploma-app - тестовое приложение и Dockerfile](https://github.com/NikolayModonov/diploma-app)

- [diploma-tf - Terraform-инфраструктура](https://github.com/NikolayModonov/diploma-tf)
