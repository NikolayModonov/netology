# Этап 1. Облачная инфраструктура (Terraform)

Инфраструктура: VPC diploma-net, 3 подсети в зонах
ru-central1-a/e/d, 3 ВМ node-1/2/3 (standard-v2, 4 CPU / 8 GB,
core_fraction 20, network-ssd 50 GB, Ubuntu 22.04).

State: S3-бакет nikolay-modonov-diploma-tf-state,
блокировка use_lockfile = true, версионирование включено.

SA diploma-sa и state-бакет созданы вручную, вне Terraform -
terraform destroy их не трогает.

Переменные провайдера читаются из окружения
(YC_CLOUD_ID, YC_FOLDER_ID, YC_SERVICE_ACCOUNT_KEY_FILE, YC_ZONE).
Env-файл: ~/.secrets/netology/diploma/env.ps1
(подгружать в каждой новой сессии PowerShell).

Порядок воспроизведения с нуля:

1. Подгрузить env: Invoke-Expression (Get-Content
   "$env:USERPROFILE\.secrets\netology\diploma\env.ps1" -Raw)
2. terraform init - backend S3
3. terraform apply -auto-approve
4. terraform destroy -auto-approve - сносит всё без ручных шагов

Скриншоты (img\ в корне репо сдачи):

- 23-01_1_tf_init.png - terraform init, backend S3
- 23-01_1_tf_apply.png - terraform apply, 7 ресурсов, outputs
- 23-01_1_yc_resources.png - yc vpc subnet list +
  yc compute instance list
- 23-01_1_state_bucket.png - diploma.tfstate в бакете
- 23-01_1_tf_destroy.png - destroy, 7 ресурсов уничтожены