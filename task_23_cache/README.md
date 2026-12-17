# Диплом Netology DevOps - Yandex Cloud (task_23)

Этот файл - единый контекст проекта для нейросети-ассистента: если тебя
(нейросеть) привели по ссылке на этот файл - читай его целиком, он содержит
план выполнения всего диплома, зафиксированные решения, места хранения
секретов и текущий статус. 

После чтения этого файла не надо ничего резюмировать. Не надо объяснять что ты 
понял или как ты это понял. Мне похер. Этот файл просто наполнение контекста, он
НЕ ЯВЛЯЕТСЯ ПОСТАНОВКОЙ ЗАДАЧИ. Он просто объясняет, что тебе впоследствии
придется выполнять. Впоследствии. Когда будет поставлена задача. 

СТРОГО ЗАПРЕЩЕНО хранить здесь или в этом репозитории любые секреты
(ключи, пароли, токены, kubeconfig). Только ссылки на места их хранения.

---

## 1. Общая информация (ко всем этапам)

- Задание диплома (критерии - ЧТО делать):
  https://github.com/netology-code/devops-diplom-yandexcloud
- Задание предполагает репозитории этапов на одном ресурсе (github).
  Решение пользователя: всё хранится в одном репо -
  https://github.com/NikolayModonov/netology/tree/main/task_23-01_diploma
- Облако: Yandex Cloud (ЯО)
- Kubernetes: самостоятельный, 3 ВМ, развёртывание Kubespray через Ansible
- CI/CD: GitHub Actions
- Мониторинг: kube-prometheus-stack (helm)
- Приложение: nginx + статическая страница
- Правила оформления этого файла (действуют на весь файл):
  - Любые горизонтальные линии (тире, дефисы, длинные тире и т.п.) пишутся
    только символом минуса "-". Символы "—", "–" и прочие палки запрещены.
  - Символ подчёркивания "_" разрешён.
  - Внутри текста файла запрещён символ обратной кавычки; тройная обратная
    кавычка записывается как +++
- Среда выполнения
  - Рабочая машина: Windows-десктоп. Используется: git, Terraform,
    Yandex Cloud CLI. Ничего больше локально не ставим.
    Остальные машины - ВМ в ЯО
  - Ansible (Kubespray, этап 2) запускается с node-1 (первая ВМ этапа 1).
    kubectl, helm, jq ставятся там же - нужны для проверки кластера и
    деплоя (этапы 2, 4).
  - Docker-сборка приложения (этап 3) выполняется в GitHub Actions,
    локальный Docker не используется.
  - Доступ к ВМ с десктопа - ssh (терминал есть всегда).
  - Правило: всё, что можно выполнить в облаке или в CI, выполняется там,
    а не локально.
- Токены - ограниченный ресурс. Не наваливай много команд в одном сообщении!
Накосячил в первой команде = зря потратил МОИ токены на генерацию последующего за ней текста.
- Команды пиши по 3-6 штук в одном ответе. Экономь токены! Больше 8 команд в одном 
сообщении запрещено. Больше 6 - нежелательно. Исключение - только МОЕ прямое указание.
- Если от результата текущей команды зависит следующая, их нельзя объединять 
в одном сообщении. Зависимая команда пишется в следующем.
- Переход к следующему блоку подтверждается пользователем, после успешного 
  завершения текущего блока. 
- Правила работы нейросети-ассистента (действуют на весь файл и все ответы):
  - После чтения файла НЕ резюмировать, НЕ описывать что понял и как понял.
  - Присылание этого файла и контекста НЕ является постановкой задачи! Задача ставится только явной однозначной формулировкой! Если задачи нет - пишешь "Жду задачу." Ничего не создавать! Не писать! Не начинать работу!
  - Этот файл + задание диплома + дополнительная информация = наполнение контекста. Это НЕ задача! 
  - После явной постановки задачи можно приступать сразу, не спрашивать, если задача однозначна и противоречий в контексте нет.
  - Если видишь ошибку или нерабочую схему - сообщить об этом одной строкой. Без объяснений! Объяснения не нужны, если не были явно запрошены.
- В конце каждого сеанса работы ресурсы облака уничтожать
  (terraform destroy -auto-approve) для экономии баланса.
  Ассистент в конце сеанса сам предлагает команду destroy и напоминает
  о правиле. Инфраструктура поднимается заново через terraform apply
  при следующем сеансе. Допустимое исключение - ресурсы, нужные для
  долгоживущего результата этапа (по согласованию с пользователем)








## 2. Репозитории (ко всем этапам)

- Несколько отдельных репозиториев
  - diploma-tf - Terraform: VPC, подсети, ВМ, backend state
  - diploma-ansible - Kubespray, inventory
  - diploma-app - nginx конфиг, Dockerfile, статика, CI/CD workflow
  - diploma-k8s - helm-чарты и манифесты (monitoring, app, ingress)
  - diploma-report - главный README отчёта со ссылками на репозитории выше
- Репозиторий с финальной версией диплома, который сдаётся: https://github.com/NikolayModonov/netology/tree/main/task_23-01_diploma
- Репозиторий наполняется по мере готовности каждого этапа.
- Этот файл (https://github.com/NikolayModonov/netology/tree/main/task_23_cache/README.md) - контекст проекта: техническая информация, план и текущий статус. Текущий этап смотреть в статусе соответствующего этапа, начинать работу только с него.
- Рабочие материалы (код, скриншоты, README этапов) ведутся в репозитории сдачи; этот файл - только контекст, их не дублирует.
- Файлы man\md-instruction.md и man\screen-instruction.md можешь игнорировать, это инструкции к скриншотам и маркдауну, они нужны чисто формально.
- Имена скриншотов: 23-<номер таски>_<номер этапа>_<уникальное имя>.png
  (пример: 23-01_1_tf_init.png), хранятся в img\ корня репо сдачи

## 3. Зафиксированные решения (ко всем этапам)

- ВМ: standard-v2, 4 CPU / 8 GB RAM, core_fraction 20, диск network-ssd 50
  GB, Ubuntu 22.04, 3 шт (ru-central1-a/e/d)
- K8s: 1 control-plane + 2 worker, CNI calico (Kubespray stacked)
- Ansible (Kubespray) запускается с node-1, отдельная mgmt-ВМ не создаётся
- Backend TF state: S3-бакет nikolay-modonov-diploma-tf-state, блокировка
  use_lockfile = true, у бакета включено версионирование. YDB не
  используется.
- SA diploma-sa и state-бакет созданы вручную один раз, вне Terraform.
  terraform destroy их не трогает.
- diploma-sa имеет роли на фолдере: editor, storage.admin, vpc.admin,
  compute.admin, load-balancer.admin, kms.keys.encrypterDecrypter,
  iam.serviceAccounts.admin. 
  Проверено list-access-bindings, роли выданы. 
  Проверка: yc resource-manager folder list-access-bindings <folder_id>. 
  Недостающие можно выдать через
  yc resource-manager folder add-access-binding (см. команду выше).
- Роль container-registry.admin у SA не нужна (registry - DockerHub).
- Провайдер yandex в main.tf - пустой блок, читает переменные окружения
  YC_CLOUD_ID, YC_FOLDER_ID, YC_SERVICE_ACCOUNT_KEY_FILE, YC_ZONE.
- Registry: НАЧИНАЕМ С DockerHub (публичный образ, imagePullSecret не нужен).
  ВНИМАНИЕ: задание требует приватный Yandex Container Registry. Если
  преподаватель придирётся - переключаемся на YCR на этапе 3.
- CI/CD-terraform (требование задания об автоприменении TF) закрывается 
  GitHub Actions workflow в diploma-tf: plan на PR, apply при merge в main.
  Отдельный Atlantis не нужен.
- Поток данных между этапами:
  - TF outputs (IP ВМ, id подсетей) -> ansible inventory этапа 2
  - kubeconfig этапа 2 -> GitHub Secrets -> этапы 4 и 5
  - имя образа этапа 3 -> Deployment этапа 4 и workflow этапа 5
  - SA JSON-ключ (создан вручную, вне этапов) -> GitHub Secrets -> CI/CD-terraform
  - DockerHub/YCR creds -> GitHub Secrets -> workflow этапа 5

## 5. Места хранения секретов (ко всем этапам, самих секретов здесь НЕТ)

- ~/.secrets/netology/diploma/key.json - SA JSON-ключ diploma-sa
- ~/.secrets/netology/diploma/env.sh - для Linux (node-1): экспортирует
  YC_CLOUD_ID, YC_FOLDER_ID, YC_SERVICE_ACCOUNT_KEY_FILE, YC_ZONE
- ~/.secrets/netology/diploma/env.ps1 - те же переменные для PowerShell
  на десктопе
- ~/.ssh/terraform-yc.pub - ssh-ключ для ВМ, путь в переменной
  ssh_public_key_path
- terraform.tfvars НЕ используется, terraform.tfvars.example удалён:
  переменных под него в коде не осталось
- SA JSON-ключ для CI/CD-terraform: GitHub Secrets репозитория diploma-tf
  (имена секретов зафиксировать при создании)
- DockerHub creds: GitHub Secrets репозитория diploma-app
  (DOCKERHUB_USERNAME, DOCKERHUB_TOKEN)
- kubeconfig: GitHub Secrets репозиториев diploma-k8s и diploma-app
  (KUBECONFIG_B64)

---

## 6. Этап 1. Terraform-инфраструктура (репо diploma-tf, директория
src/01_diploma-tf репо сдачи)

Требования:
- backend "s3": бакет ЯО, блокировка use_lockfile = true, у бакета
  включено версионирование (YDB не используется)
- apply с нуля поднимает VPC + ВМ; destroy сносит всё без ручных шагов

Решения этапа (используются только здесь):
- ВМ 4 CPU / 8 GB RAM, core_fraction 20, диск network-ssd 50 GB
- SA (diploma-sa) и state-бакет (nikolay-modonov-diploma-tf-state)
  созданы вручную ОДИН раз, вне Terraform; destroy их не трогает.
  Terraform управляет только VPC + ВМ
- Провайдер yandex - пустой блок, читает переменные окружения
  (YC_CLOUD_ID, YC_FOLDER_ID, YC_SERVICE_ACCOUNT_KEY_FILE, YC_ZONE)

Скриншоты этапа (в img\ корня репо сдачи, ссылка в README этапа):
- 23-01_1_tf_init.png - terraform init, backend S3
- 23-01_1_tf_apply.png - terraform apply, 7 ресурсов, outputs
- 23-01_1_yc_resources.png - yc vpc subnet list +
  yc compute instance list
- 23-01_1_state_bucket.png - diploma.tfstate в бакете
- 23-01_1_tf_destroy.png - destroy, 7 ресурсов уничтожены

Структура кода этапа:
+++text
src/01_diploma-tf/
  main.tf      - провайдер (пустой блок), backend s3
                 (bucket: nikolay-modonov-diploma-tf-state,
                 use_lockfile = true), data-источник ubuntu-2204-lts
  network.tf   - network diploma-net + подсети s1/s2/s3
                 (diploma-subnet-1/2/3, 10.10.1-3.0/24, зоны a/e/d)
  vms.tf       - 3 ВМ k8s_node (node-1/node-2/node-3) по зонам a/e/d
  variables.tf - ssh_public_key_path
  outputs.tf   - публичные/приватные IP ВМ, id сети/подсетей
+++

Статус этапа: ЗАВЕРШЁН

- main.tf, network.tf, vms.tf, variables.tf, outputs.tf - готово
- bootstrap.sh / bootstrap.ps1 - в репо отсутствуют, удалять нечего
- env.ps1 - создан вручную в C:\Users\User\.secrets\netology\diploma\
  (YC_CLOUD_ID, YC_FOLDER_ID, YC_SERVICE_ACCOUNT_KEY_FILE, YC_ZONE,
  AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY), проверен
- diploma.tfvars в secrets-каталоге кодом не используется,
  можно удалить
- terraform init и terraform apply прошли: 7 ресурсов, ВМ
  node-1/2/3 RUNNING в зонах a/e/d, outputs получены
- Проверено yc vpc subnet list и yc compute instance list
- backend key в main.tf: diploma.tfstate
- README этапа создан: src\01_diploma-tf\README.md
- Скриншоты сняты все пять: 23-01_1_tf_init, 23-01_1_tf_apply,
  23-01_1_yc_resources, 23-01_1_state_bucket, 23-01_1_tf_destroy
- Этап 1 выполнен полностью: apply, проверка, state в бакете,
  destroy без ручных шагов

Дополнения и изменения этапа (зафиксировано по ходу выполнения):

- Зона ru-central1-b недоступна для создания ВМ в аккаунте. node-2
  перенесена в ru-central1-e, подсеть 2 - тоже. Итоговые зоны нод:
  node-1 - ru-central1-a, node-2 - ru-central1-e, node-3 - ru-central1-d
- Переименование: ноды node-1/node-2/node-3 (были node-1/b/d),
  подсети diploma-subnet-1/2/3 (были a/b/d), id ресурсов в TF - s1/s2/s3
- У state-бакета включено версионирование:
  yc storage bucket update --name nikolay-modonov-diploma-tf-state --versioning versioning-enabled
- У diploma-sa выданы роли на фолдере: editor, storage.admin, vpc.admin,
  compute.admin, load-balancer.admin, kms.keys.encrypterDecrypter,
  iam.serviceAccounts.admin (container-registry.admin не выдаётся - registry DockerHub)
- Создан статический access-key diploma-sa для state-бакета
  (AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY, лежат в env-файлах секретов)
- Backend s3 в main.tf: endpoints { s3 = https://storage.yandexcloud.net },
  use_lockfile = true, skip_credentials_validation,
  skip_region_validation, skip_metadata_api_check,
  skip_requesting_account_id, skip_s3_checksum
- Запуск PS-скриптов в системе запрещён политикой: env-файл подгружается
  командой Invoke-Expression (Get-Content ~/.secrets/netology/diploma/env.ps1 -Raw),
 terraform apply запускать с -auto-approve
- terraform providers lock не проходит: registry.terraform.io ограничен.
  На этапе 4 в CI использовать зеркало terraform-mirror.yandexcloud.net
- Подгрузка перед командами terraform: 
  Invoke-Expression (Get-Content "$env:USERPROFILE\.secrets\netology\diploma\env.ps1" -Raw). 
  Переменные живут только в текущей сессии PowerShell - подгружать в каждой новой сессии
- terraform destroy прошёл: 7 ресурсов уничтожены без ручных
  шагов (destroy в конце сеанса по правилу раздела 1).
  Этап 2 начинается с terraform apply -auto-approve
- ssh-ключ для доступа к ВМ - ~/.ssh/terraform-yc, не стандартное имя, 
  поэтому ssh всегда запускать с явным указанием ключа:
  ssh -i ~/.ssh/terraform-yc ubuntu@<публичный IP>
- apt на ВМ вызывает needrestart с интерактивным меню (розовый экран
  "Daemons using outdated libraries"). Все apt-установки на ВМ
  запускать неинтерактивно:
  sudo NEEDRESTART_MODE=a DEBIAN_FRONTEND=noninteractive apt install -y ...
- ПРАВИЛО ДЛЯ АГЕНТА: при чтении кэша в начале сеанса и при переходе
  к этапу2. Агент ДОЛЖЕН сам напомнить Заказчику: впереди есть
  долгие операции (apt, pip install, клонирование Kubespray,
  cluster.yml до 20-30 мин). Агент дважды напоминает о долгой операции 
  на ВМ: перед началом Этапа 1 и перед началом Этапа 2. 
- pip3 install по умолчанию не показывает прогресс в не-tty - выглядит
  как зависание. Это норма. Долгие pip-установки запускать в фоне:
  nohup pip3 install ... > /tmp/pip-install.log 2>&1 & (PID: $!),
  чекер: while true; do date; pgrep -f "pip3 install" && echo RUN ||
  { echo DONE; tail -5 /tmp/pip-install.log; break; }; sleep 60; done
- Пользователь на ВМ - ubuntu. hostname на ВМ возвращает id ВМ, а не
  node-1/2/3 - это норма ЯО
- Проверка ssh: ssh -i ~/.ssh/terraform-yc ubuntu@<IP> "hostname && uptime"
- Outputs (node_public_ips, node_private_ips) меняются при каждом
  apply - inventory этапа 2 всегда собирать из актуальных outputs.
  Актуальные на текущий apply: node-1 89.169.157.4 / 10.10.1.28,
  node-2 217.198.170.214 / 10.10.2.23, node-3 153.51.190.207 / 10.10.3.5
- ansible-core 2.16.14 на node-1 ставится из-под ubuntu без sudo,
  PATH: ~/.local/bin (export PATH=$PATH:~/.local/bin)




## 7. Этап 2. Kubernetes-кластер (репо diploma-ansible)

### ПЛАН
- Берём Kubespray (release или submodule)
- inventory.ini заполняется из TF outputs этапа 1
- ansible-playbook -i inventory.ini cluster.yml -> 1 control-plane + 2 worker, calico
- kubeconfig забираем с первой ВМ (scp/ansible fetch)
- Критерий: kubectl get pods --all-namespaces без ошибок, все ноды Ready
- Скриншоты (имена 23-01_2_*): описать по заданию при выполнении
<<<<<<< HEAD
- Статус: В ПРОЦЕССЕ

### ПРОЦЕСС
Выполнено (node-1, ubuntu@89.169.157.4):
1. apt update && apt install python3-pip git curl jq - выполнено,
   выскочило needrestart-меню, закрыто Enter (Ok)
2. pip3 install --user "ansible-core==2.16.14" - запущено в фоне
   (лог /tmp/pip-install.log), чекер по циклу выше

Далее, НЕ ПРОВЕРЕНО:
3. export PATH=$PATH:~/.local/bin && ansible --version
4. git clone --depth 1 --branch v2.25.0
   https://github.com/kubernetes-sigs/kubespray.git ~/kubespray
   (v2.25.0 требует ansible-core 2.16.x - совместимо с п.2)
5. pip3 install --user -r ~/kubespray/requirements.txt (в фоне)
6. cp -rfp ~/kubespray/inventory/sample ~/kubespray/inventory/diploma
7. inventory/diploma/inventory.ini (НЕ ПРОВЕРЕНО, ip из outputs):
+++text
[kube_control_plane]
node-1 ansible_host=10.10.1.28 ip=10.10.1.28

[etcd]
node-1

[kube_node]
node-1 ansible_host=10.10.1.28 ip=10.10.1.28
node-2 ansible_host=10.10.2.23 ip=10.10.2.23
node-3 ansible_host=10.10.3.5 ip=10.10.3.5

[k8s_cluster:children]
kube_control_plane
kube_node
+++
   + в inventory/diploma/group_vars/all/all.yml:
   ansible_user: ubuntu, bastion не нужен
   (по умолчанию kubespray пробует root - это НЕ ПРОВЕРЕНО,
   при ошибке specify ansible_user=ubuntu в all.yml)
8. ssh-доступ node-1 -> node-2/3: с node-1 создать ключ
   ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519,
   вставить pub-ключ в authorized_keys node-2/3 с десктопа
   (НЕ ПРОВЕРЕНО; вариант B: ssh-agent forwarding с десктопа,
   не проверено; вариант C: ansible_ssh_pass, не проверено)
9. cd ~/kubespray && ansible all -i inventory/diploma/inventory.ini
   -m ping (проверка до запуска, НЕ ПРОВЕРЕНО)
10. ansible-playbook -i inventory/diploma/inventory.ini cluster.yml
    -b -u ubuntu --become-user=root (НЕ ПРОВЕРЕНО; долгая, 20-30 мин,
    запускать первой и ждать; возможны докачки образов - если упадёт,
    перезапуск той же командой)
11. kubeconfig: /etc/kubernetes/admin.conf на node-1. Забрать:
    sudo cp /etc/kubernetes/admin.conf ~/config && sudo chown ubuntu ~/config
    (НЕ ПРОВЕРЕНО), затем с десктопа scp:
    scp -i ~/.ssh/terraform-yc ubuntu@89.169.157.4:~/config ./
12. Проверка (НЕ ПРОВЕРЕНО): kubectl --kubeconfig=./config get nodes
    (1 Ready control + 2 Ready worker), kubectl --kubeconfig=./config
    get pods -A - все Running, нет CrashLoopBackOff
13. kubeconfig содержимое -> GitHub Secrets KUBECONFIG_B64
    (diploma-k8s и diploma-app) - этапы 4-5
14. kubeconfig НЕ хранить в репо

Скриншоты (23-01_2_*): описать по заданию при выполнении.
Решения: Kubespray release v2.25.0, CNI calico, stacked etcd,
control-plane node-1. 


### УЧЕСТЬ!
- inventory_builder v2.26 требует ruamel.yaml, в requirements.txt его нет - ставить отдельно в venv
- inventory_builder пишет не в inventory/mycluster/hosts.yaml (каталог не создан) и назначает node2 в kube_control_plane - не соответствует плану 1 CP + 2 worker; inventory правим вручную
- Фоновый запуск через ssh: nohup БЕЗ </dev/null держит stdin ssh-канала - сессия висит, Ctrl+C убивает.
  ПРАВИЛЬНАЯ команда запуска cluster.yml:
  ssh -i $env:USERPROFILE\.ssh\terraform-yc ubuntu@89.169.153.3 "cd ~/kubespray && nohup ~/kubespray-venv/bin/ansible-playbook -i inventory/mycluster/hosts.yaml -b cluster.yml > ~/cluster.log 2>&1 < /dev/null &"
- cluster.yml 1-го прогона умер на этапе etcd (~12 мин, 277КБ лога, заголовок PLAY RECAP без recap-строк, pgrep=0).
  После destroy->apply повторить ВСЕ шаги: scp ключа+chmod, apt install python3-venv python3-pip,
  clone kubespray v2.26.0, venv+requirements+ruamel.yaml, ручной inventory, ansible ping - потом cluster.yml
- Команда мониторинга из ПРОЦЕСС (while/grep PLAY RECAP) - оставить


### ПРОЦЕСС
- Статус: В ПРОЦЕССЕ
- apply прошёл: node-1 89.169.153.3 / node-2 93.77.164.45 / node-3 153.51.173.26, приватные 10.10.1.27/10.10.2.18/10.10.3.24.
  node-3 с десктопа по ssh недоступна (ТСПУ), изнутри облака работает - не мешает
- Приватный ключ: scp ~/.ssh/terraform-yc (десктоп) -> node-1 ~/.ssh/terraform-yc, chmod 600, пользователь ВМ ubuntu.
  ssh node-1 -> node-2/3 по приватным IP проверен
- На node-1: apt install python3-venv python3-pip; git clone --depth 1 --branch v2.26.0
  https://github.com/kubernetes-sigs/kubespray.git ~/kubespray; python3 -m venv ~/kubespray-venv;
  pip install -r ~/kubespray/requirements.txt + отдельно ruamel.yaml
- inventory_builder НЕ использовать: пишет в inventory/sample и node2 назначает в control-plane.
  inventory написан вручную: ~/kubespray/inventory/mycluster/hosts.yaml (node1 = CP+etcd, node2/node3 = workers,
  ansible_user: ubuntu, ключ /home/ubuntu/.ssh/terraform-yc)
- ansible all -m ping -i inventory/mycluster/hosts.yaml: все 3 PONG
- cluster.yml запущен на node-1 в фоне: cd ~/kubespray && nohup ~/kubespray-venv/bin/ansible-playbook
  -i inventory/mycluster/hosts.yaml -b cluster.yml > ~/cluster.log 2>&1 &
  Мониторинг: ssh ... "tail -5 ~/cluster.log" (номер строки - следить за recap)
- cluster.yml запущен на node-1 в фоне (nohup, лог ~/cluster.log), идёт, failed=0
- Мониторинг одной строкой PS (сам остановится на PLAY RECAP):
  while($true){ $r = ssh -i $env:USERPROFILE\.ssh\terraform-yc ubuntu@89.169.153.3 "tail -2 ~/cluster.log; grep 'PLAY RECAP' ~/cluster.log"; $r; if($r -match 'PLAY RECAP'){break}; Start-Sleep -Seconds 60 }
- Ожидаемая длительность 15-40 мин (~1000 тасков, 20% vCPU)
- После recap: поставить kubectl+helm на node-1, kubeconfig из ~/kubespray/inventory/mycluster/artifacts/admin.conf -> ~/.kube/config,
  критерий kubectl get nodes (3 Ready) и get pods -A, скриншоты 23-01_2_*, kubeconfig -> KUBECONFIG_B64 в Secrets







## 8. Этап 3. Тестовое приложение (репо diploma-app)

### ПЛАН
- index.html со статикой, nginx.conf (root /usr/share/nginx/html, listen 80)
- Dockerfile: FROM nginx:stable-alpine + COPY nginx.conf и index.html
- Первая сборка и пуш образа - одноразовый запуск GitHub Actions
  workflow в diploma-app (workflow_dispatch): <user>/diploma-app:latest
- Критерий: образ в DockerHub; docker run -p 8080:80 <image> на node-1
  отдаёт страницу
- ВНИМАНИЕ: после Kubespray на нодах стоит containerd, команды docker
  там может не быть. Если docker на node-1 отсутствует - критерий
  проверять через kubectl run + port-forward или поставить nerdctl
- Статус: В ПРОЦЕССЕ

### УЧЕСТЬ!
- DockerHub-логин nmodonov (не равен GitHub-нику) - в тегах образа использовать secrets.DOCKERHUB_USERNAME
- Секреты втыкаются в GitHub на том этапе, где потребляются (DOCKERHUB_* сейчас, KUBECONFIG_B64 после этапа 2, SA-ключ на этапе 4)
- env.ps1 - локальный запуск TF на десктопе; Secrets - тот же SA-ключ для CI-runner'а


### ПРОЦЕСС
- Репо diploma-app создан (public, без README/gitignore/license), файлы: index.html, nginx.conf,
  Dockerfile (nginx:stable-alpine), .github/workflows/build.yml (workflow_dispatch,
  build-push-action, тег ${{ secrets.DOCKERHUB_USERNAME }}/diploma-app:latest)
- Секреты репо: DOCKERHUB_USERNAME, DOCKERHUB_TOKEN (PAT DockerHub Read/Write)
- Код запушен в main, workflow запущен вручную - результат ожидается
- Проверка критерия docker run - после этапа 2 (docker на нодах может отсутствовать, там containerd)
- Workflow build-and-push запущен вручную - результат НЕ подтверждён; завтра проверить зелёность Actions и образ nmodonov/diploma-app:latest в DockerHub


## 9. Этап 4. Мониторинг + деплой (репо diploma-k8s)

- helm install kube-prometheus-stack
- Grafana наружу: Service type=LoadBalancer (проще, без Ingress-контроллера);
  задание требует Ingress - при придирке добавляем ingress-nginx и Ingress
- Приложение: Deployment (replicas 2) + Service LoadBalancer port 80
- CI/CD-terraform workflow в diploma-tf: plan на PR, apply на merge в main,
  креды ЯО - SA JSON key в Secrets
- Критерий: Grafana открывается и показывает дашборды K8s, приложение
  открывается по IP LB, в Actions есть успешный apply
- Статус: НЕ НАЧАТ

## 10. Этап 5. CI/CD (репо diploma-app, .github/workflows/)

- Workflow на push в main: build -> tag latest -> docker push ->
  kubectl set image deployment/app
- Workflow на тег v*: build -> tag <тег> -> docker push -> set image + rollout
- kubectl через KUBECONFIG_B64 из Secrets
- Критерий: Actions зелёные; коммит -> новый latest в DockerHub;
  тег v1.0.0 -> образ по тегу + обновлённый Deployment в кластере
- Статус: НЕ НАЧАТ

---

## 11. Порядок работы

- Этапы: 1 -> 2 -> 3 -> 4 -> 5. Этап 3 можно делать параллельно с 1-2.
- После каждого этапа: обновить раздел "Статус" соответствующего этапа
  в этом файле, сложить скриншоты в img\ корня репо сдачи, заполнить README этапа.

## 12. Ссылки и ресурсы
пример выполнения заданий
https://github.com/irbis36/FOPS-35-gitlab-hw/tree/main/diplom