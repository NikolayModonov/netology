# Дипломный практикум в Yandex.Cloud

Цель: подготовить облачную инфраструктуру, развернуть Kubernetes кластер,
установить систему мониторинга, настроить CI/CD для тестового приложения.

Этапы:

1. Облачная инфраструктура (Terraform)
2. Kubernetes кластер (Kubespray + Ansible)
3. Тестовое приложение (nginx + Docker)
4. Мониторинг и деплой приложения (kube-prometheus-stack)
5. CI/CD (GitHub Actions)

Репозитории проекта:

- diploma-tf - Terraform-инфраструктура
- diploma-ansible - Kubespray-конфиг и inventory
- diploma-app - тестовое приложение и Dockerfile
- diploma-k8s - манифесты и helm-чарты кластера


## Этап 1. Облачная инфраструктура

Задача этапа: подготовить инфраструктуру ЯО через Terraform -
apply поднимает всё с нуля, destroy сносит всё без ручных действий,
state хранится в S3-бакете.

Выполнено:

1. Создан вручную SA diploma-sa с правами на фолдере (editor,
   storage.admin, vpc.admin, compute.admin, load-balancer.admin,
   kms.keys.encrypterDecrypter, iam.serviceAccounts.admin),
   для него создан JSON-ключ. SA и бакет выведены из-под
   управления Terraform, чтобы destroy не трогал backend.
2. Создан S3-бакет nikolay-modonov-diploma-tf-state с
   версионированием. В Terraform настроен backend s3 с блокировкой
   use_lockfile = true (YDB не используется).
3. Написана конфигурация Terraform: VPC diploma-net, подсети
   diploma-subnet-1/2/3 в зонах ru-central1-a/e/d
   (10.10.1-3.0/24), три ВМ node-1/2/3 (standard-v2, 4 CPU / 8 GB,
   core_fraction 20, network-ssd 50 GB, Ubuntu 22.04) - по ВМ
   в каждой зоне. Креды провайдера берутся из переменных
   окружения, секреты в код и репозиторий не попадают.
4. terraform init - backend S3 инициализирован,
   terraform apply - создано 7 ресурсов, outputs с публичными и
   приватными IP нод и id сети и подсетей.
5. Проверка yc vpc subnet list и yc compute instance list -
   три ВМ RUNNING в зонах a/e/d.
6. terraform destroy - уничтожено 7 ресурсов без ручных действий.

Скриншоты (img\): 23-01_1_tf_init, 23-01_1_tf_apply,
23-01_1_yc_resources, 23-01_1_state_bucket, 23-01_1_tf_destroy