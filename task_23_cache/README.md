# Диплом Netology DevOps - Yandex Cloud (task_23)

Этот файл - единый контекст для нейросети-ассистента (ИИ). Он называется кэш. 
Файл содержит план выполнения диплома, зафиксированные решения, места хранения секретов,
текущий статус задач.

СТРОГО ЗАПРЕЩЕНО 
- хранить в этом файле или в репозитории любые секреты (ключи, пароли, токены, kubeconfig
  и прочее). Разрешены ссылки на места их хранения.
- писать Пользователю что-либо без постановки задачи или вопроса. Если задача или вопрос
  не заданы, ИИ обязан сообщить об этом.

Данный файл = наполнение контекста. Он НЕ ЯВЛЯЕТСЯ ПОСТАНОВКОЙ ЗАДАЧИ. 

---
## 1. Общая информация (ко всем этапам)

### 1.1. Задание и репозитории

- Задание диплома (критерии - ЧТО делать):
  https://github.com/netology-code/devops-diplom-yandexcloud
- Задание предполагает репозитории этапов на одном ресурсе (github).
  Решение пользователя: всё хранится в одном репо -
  https://github.com/NikolayModonov/netology/tree/main/task_23-01_diploma

### 1.2. Стек проекта

- Облако: Yandex Cloud (ЯО)
- Kubernetes: самостоятельный, 3 ВМ, развёртывание Kubespray через
  Ansible
- CI/CD: GitHub Actions
- Мониторинг: kube-prometheus-stack (helm)
- Приложение: nginx + статическая страница

### 1.3. Правила оформления текстов (действуют на любые файлы
любых репозиториев)

- Любые горизонтальные линии (тире, дефисы, длинные тире и т.п.)
  пишутся только символом минус "-". Символы "—", "–" и прочие палки
  запрещены.
- Символ подчёркивания "_" разрешён.

### 1.4. Среда выполнения

- Рабочая машина: Windows-десктоп. Используется: git, Terraform,
  Yandex Cloud CLI. Ничего больше локально не ставим.
  Остальные машины - ВМ в ЯО
- Ansible (Kubespray, этап 2) запускается с node-1 (первая ВМ этапа 1).
  kubectl, helm, jq ставятся там же - нужны для проверки кластера и
  деплоя (этапы 2, 4).
- Docker-сборка приложения (этап 3) выполняется в GitHub Actions,
  локальный Docker не используется.
- Доступ к ВМ с десктопа - ssh (терминал есть всегда).
- Правило: всё, что можно выполнить в облако или в CI, выполняется
  там, а не локально.
- Все команды выполняются в PowerShell.

### 1.5. Правила команд и ответов ИИ

- Команды пиши по 3-6 штук в одном ответе (больше 8 запрещено,
  больше 6 нежелательно, исключение - только МОЁ прямое указание).
  Экономь токены!
- Если от результата текущей команды зависит следующая, их нельзя
  объединять в одном сообщении. Зависимая команда пишется в следующем.
- Переход к следующему блоку подтверждается пользователем, после
  успешного завершения текущего блока.
- Многострочные команды: одна команда на строку, все команды одним
  блоком; в конце каждого блока команд для консоли, добавляется
  энтер и пробел.
- Обрыв означает, что Пользователь прервал ИИ, когда ИИ делал не то,
  что приказано. При обрыве в следующем ответе запрещено продолжать
  или совершать любые действия, кроме явного приказа Пользователя
- IP и любые изменяемые значения в командах НЕ хардкодятся.
- Значения задаются переменными сессии с префиксом netology
  (пример: $netologyNode1) из актуальных outputs.
- Если ассистент не знает актуальных значений, он сообщает это
  Пользователю и даёт команды для получения значений, затем команды
  для фиксации значений в переменных.
- Если видишь ошибку или нерабочую схему - сообщить об этом одной
  строкой. Без объяснений! Объяснения не нужны, если пользователь
  не запрашивал.
- Команда отправляется только целиком готовой к запуску: реальные
  параметры, без плейсхолдеров. Неизвестный параметр - сначала
  уточнить у Заказчика, потом давать команду.
- ПРАВИЛО КЛИКАБЕЛЬНОСТИ: в ответах ИИ, для копирования одним
  кликом, текст заключать в одиночные обратные кавычки. Называется
  кликабельный текст.
- ФОРМАТ ОТВЕТОВ С ТЕКСТОМ markdown (игнорировать запрещено!):
  - Блок кода - это символы между тройными обратными кавычками,
    например +++code <ТЕКСТ> +++
  - Обратные кавычки внутри блока кода строго запрещены.
  - Весь ответ ИИ целиком не считается блоком кода. Блоки кода
    находятся только внутри ответа.
  - Для имитации вложенности, внутри блока кода разрешено заменять
    три обратные кавычки тремя плюсами. Например:
    +++markdown-text <ТЕКСТ> +++bash <КОМАНДЫ> +++ <ТЕКСТ> +++

### 1.6. Правила ведения кэша

- Созданные репозитории явно прописываются в кэше (имя, видимость,
  содержимое на момент создания). Если репозиторий в кэше явно не
  прописан - он не создан или его наличие не подтверждено.
  Ассистент не считает репозиторий существующим без такой записи.
- Текст для кэша предоставляется цельными блоками кода markdown.
  Такой блок можно копировать и вставлять целиком, Пользователь не
  должен делить блок на части самостоятельно. Блоков в ответе может
  быть несколько.
- Замена существующего текста кэша оформляется двумя целыми блоками:
  сначала целиком удаляемый фрагмент, затем целиком фрагмент на его
  место. Опираться можно только на текст, реально присутствующий
  в кэше.
- Ширина строки файла кэша до 80 символов. Обрезается по пробелу
  перед 80м символом
- Временные значения, актуальные только в текущей сессии, в кэш
  не пишутся
- В кэш пишутся долгосрочные значения, одинаковые в разных сессиях.
- Самопроверка актуальности (обязательно, вместо ручной фиксации
  каждого изменения): ассистент сам проверяет перед использованием
  и в начале сеанса:
  - существование репозиториев и секретов, нужных текущему этапу
  - актуальность секретов, привязанных к живым ресурсам
    (KUBECONFIG_B64 - после каждого пересоздания кластера)
  - результаты workflow (зелёность ранов, наличие образа в registry)
  - актуальность облачных ресурсов (terraform outputs, состояние ВМ)

### 1.7. Жизненный цикл ВМ между сеансами

- До сдачи диплома (ориентировочно 3-6 дней) ресурсы облака НЕ
  уничтожаются. В конце каждого сеанса ВМ ОСТАНАВЛИВАЮТСЯ (yc compute
  instance stop по всем трём нодам), в начале следующего сеанса
  запускаются (yc compute instance start) и кластер поднимается сам.
  terraform destroy - только ПОСЛЕ защиты диплома
- Остановка/запуск ВМ между сеансами (пока IP динамические):
  - yc compute instance stop node-1 / node-2 / node-3 - гасит ВМ,
    оплата vCPU+RAM прекращается, диск и IP продолжают
    тарифицироваться. Ориентир: гашение экономит ~2/3 суточных
    расходов
  - yc compute instance start node-1 / node-2 / node-3 - запуск,
    кластер поднимается сам за пару минут (проверка с node-1)
  - Динамический публичный IP освобождается при stop, при start
    выдаётся новый: SSH-адреса и kubeconfig с десктопа протухают
  - Актуальные IP смотреть: yc compute instance list (на десктопе),
    terraform output врёт без предварительного terraform refresh
  - Приватные IP (10.10.x.x) постоянные, не меняются
  - Статический IP - отдельный ресурс ЯО, привязывается к ВМ,
    переживает stop/start. Дестрой не нужен: добавить
    yandex_vpc_address в vms.tf, apply пересоздаст ВМ, далее этап 2
    заново
  - После гашения ВМ ассистент выдаёт команды проверки активных
    ресурсов: yc compute instance list, yc compute disk list,
    yc vpc address list, yc storage bucket list (приватные IP в
    address list не тарифицируются)
  - Расходы и сроки: сдача диплома ориентировочно через 6 дней,
    расходы считать на 1-2 недели

### 1.8. Активная проблема: 
SSH с десктопа к ВМ ЯО не работает, TCP 22 к ЯО режется из домашней сети
Подтверждено тестами на свежей тестовой ВМ 51.250.69.117
(terraform apply из src/test, hostname fhm6d0jd7cppupf38p72):
- домашний WiFi (192.168.9.228): ping True (38 ms), TCP 22
  False, ssh -> Connection timed out => TCP дропается на пути,
  sshd жив (иначе был бы refused), ICMP при этом проходит
- VPN (tun2socks, blacktemple, 10.0.236.10): TNC TcpTestSucceeded
  True - иллюзия, локальный accept туннеля; ssh через туннель ->
  "Connection closed by ... port 22" сразу после коннекта,
  данных нет. Симптом сменился с "висит на баннере
  kex_exchange_identification" на мгновенный close
- другая сеть (WiFi, SourceAddress 10.67.116.135): TCP 22 True,
  ssh полностью прошёл (после accept-new; перед этим BatchMode
  отказал на новом ключе - "Host key verification failed", это
  НЕ сетевая проблема)
- финальный таймаут после успеха: интерфейс не зафиксирован -
  повторить с записью InterfaceAlias/SourceAddress на попытке

Вывод: TCP 22 к ЯО режется из домашней сети 192.168.9.x
(ICMP проходит, TCP дропается), VPN-путь данных не доставляет,
из сети 10.67.x всё работает. Виновник - путь от пользователя,
сторона ЯО/sshd исключены (логин прошёл из чистой сети).

Открытое: (а) что за сеть 10.67.116.135; (б) был ли финальный
таймаут из неё же - если да, блок не константный.

Следующий шаг:
- с десктопа из 10.67.x: 10 попыток TNC+ssh подряд с записью
  SourceAddress и состояния VPN на каждой
- GitHub Actions runner: workflow_dispatch в diploma-app, БЕЗ
  секретов, bash /dev/tcp к 51.250.69.117:22 и IP нод, N попыток
  + чтение баннера из сокета
Рабочие варианты для этапа 2: команды этапа 2 через
Actions-runner или из 10.67.x; либо sshd на пропускаемый порт,
либо туннель через HTTPS.

Состояние облака: node-1/2/3 STOPPED со статическими IP
(51.250.73.29 / 153.51.118.111 / 84.201.149.161), бакет жив,
тестовая ВМ RUNNING: 51.250.69.117 (hostname
fhm6d0jd7cppupf38p72, state локальный), кластер поднимается
этапом 2 (план раздела 11).
 

## 2. Репозитории (ко всем этапам)

- Несколько отдельных репозиториев
  - diploma-tf - Terraform: VPC, подсети, ВМ, backend state
  - diploma-ansible - Kubespray, inventory
  - diploma-app - nginx конфиг, Dockerfile, статика, CI/CD workflow
  - diploma-k8s - helm-чарты и манифесты (monitoring, app, ingress)
  - diploma-report - главный README отчёта со ссылками на репозитории выше
- Репозиторий с финальной версией диплома, который сдаётся:
  https://github.com/NikolayModonov/netology/tree/main/task_23-01_diploma
- Репозиторий наполняется по мере готовности каждого этапа.
- Этот файл
  (https://github.com/NikolayModonov/netology/tree/main/task_23_cache/README.md)
  - контекст проекта: техническая информация, план и текущий статус.
  Текущий этап смотреть в статусе соответствующего этапа,
  начинать работу только с него.
- Рабочие материалы (код, скриншоты, README этапов) ведутся в репозитории
  сдачи; этот файл - только контекст, их не дублирует.
- Файлы man\md-instruction.md и man\screen-instruction.md можешь
  игнорировать, это инструкции к скриншотам и маркдауну,
  они нужны чисто формально.
- Имена скриншотов: 23-<номер таски>_<номер этапа>_<уникальное имя>,
  без расширения (пример: 23-01_1_tf_init), хранятся в img\ корня репо сдачи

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
  yc resource-manager folder add-access-binding.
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
- terraform destroy прошёл (в т.ч. в конце каждого сеанса по правилу
  раздела 1): 7 ресурсов уничтожены без ручных шагов.
  Этап 2 начинается с terraform apply -auto-approve
- ssh-ключ для доступа к ВМ - ~/.ssh/terraform-yc, не стандартное имя,
  ssh всегда с явным ключом через переменные сессии
  ($netologyKey, $netologyNode1 - задаются в этапе 2, ПРОЦЕСС)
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
  чекер (pgrep самозахватывается, использовать ps + grep со скобкой):
  while true; do date; ps aux | grep -c "[p]ip3 install" && echo RUN ||
  { echo DONE; tail -5 /tmp/pip-install.log; break; }; sleep 60; done
- Пользователь на ВМ - ubuntu. hostname на ВМ возвращает id ВМ, а не
  node-1/2/3 - это норма ЯО
- Проверка ssh: ssh -i $netologyKey ubuntu@$netologyNode1 "hostname && uptime"
- Outputs (node_public_ips, node_private_ips) меняются при каждом
  apply - inventory этапа 2 всегда собирать из актуальных outputs,
  IP в кэш не хардкодятся
- Дополнение этапа 1 (статические IP):
  - В vms.tf добавляются 3 ресурса yandex_vpc_address (тип STATIC, зоны
    a/e/d) и привязка к node-1/2/3
  - Смена nat_ip форсирует пересоздание ВМ: apply снесёт и поднимет их
    заново, после чего этап 2 выполняется заново (последний раз)
  - Тарифная поправка: активный публичный IP НЕ бесплатный, примерно
    0,26 руб/ч (0,26352); неактивный статический -
    0,26352 + 0,34038 = 0,6039 руб/ч за адрес



## 7. Этап 2. Kubernetes-кластер (репо diploma-ansible)

### ПЛАН

- Kubespray v2.26.0 на node-1 (venv ~/kubespray-venv, ansible-core из requirements.txt + ruamel.yaml отдельно)
- inventory пишется вручную: ~/kubespray/inventory/mycluster/hosts.yaml
- cluster.yml в фоне через nohup: 1 control-plane + 2 worker, calico
- kubeconfig: /etc/kubernetes/admin.conf на node-1 (artifacts пуст,
  kubeconfig_localhost в v2.26 выключен), затем GitHub Secrets
  KUBECONFIG_B64 (diploma-k8s и diploma-app)
- Критерий: kubectl get nodes (3 Ready), get pods -A без CrashLoopBackOff
- Скриншоты 23-01_2_* по заданию при выполнении

### ПРОЦЕСС

- Статус этапа: ЗАВЕРШЁН (кластер, Secrets, скриншоты сделаны). 
- Осталось: создать и заполнить репо diploma-ansible (inventory hosts.yaml) -
  наличие этого репо не подтверждено.
- Все команды выполняются в PowerShell на десктопе, переменные сессии
  задаются после каждого apply из актуальных outputs (живут в текущей сессии):

+++bash
 $netologyKey = "$env:USERPROFILE\.ssh\terraform-yc"
 $netologyNode1 = <ВНЕШНИЙ IP НОДЫ 1>
 $netologyNode2 = <ВНЕШНИЙ IP НОДЫ 2>
 $netologyNode3 = <ВНЕШНИЙ IP НОДЫ 3>
 $netologyPriv1 = <ПРИВАТНЫЙ IP НОДЫ 1>
 $netologyPriv2 = <ПРИВАТНЫЙ IP НОДЫ 2>
 $netologyPriv3 = <ПРИВАТНЫЙ IP НОДЫ 3>
+++

Шаг 1. Проверка ssh на node-1 и копирование приватного ключа на неё
(для доступа node-1 -> node-2/3 по приватным IP):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "hostname && uptime"
scp -i $netologyKey $netologyKey ubuntu@$netologyNode1:.ssh/terraform-yc
ssh -i $netologyKey ubuntu@$netologyNode1 "chmod 600 ~/.ssh/terraform-yc"
+++

Шаг 2. Пакеты и Kubespray v2.26.0 на node-1:

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "sudo NEEDRESTART_MODE=a DEBIAN_FRONTEND=noninteractive apt-get update && sudo NEEDRESTART_MODE=a DEBIAN_FRONTEND=noninteractive apt-get install -y python3-venv python3-pip git curl jq"
ssh -i $netologyKey ubuntu@$netologyNode1 "git clone --depth 1 --branch v2.26.0 https://github.com/kubernetes-sigs/kubespray.git ~/kubespray"
+++

Шаг 3. venv и зависимости (pip в фоне, 3-5 мин, ждать "Successfully installed"):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "python3 -m venv ~/kubespray-venv && nohup ~/kubespray-venv/bin/pip install -r ~/kubespray/requirements.txt ruamel.yaml > /tmp/pip-install.log 2>&1 < /dev/null & echo BG_STARTED"
ssh -i $netologyKey ubuntu@$netologyNode1 "tail -3 /tmp/pip-install.log"
+++

Шаг 4. inventory вручную (inventory_builder не использовать), приватные IP
подставляются переменными:

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "mkdir -p ~/kubespray/inventory/mycluster && cat > ~/kubespray/inventory/mycluster/hosts.yaml << 'EOF'
all:
  hosts:
    node-1:
      ansible_host: $netologyPriv1
      ip: $netologyPriv1
      ansible_user: ubuntu
      ansible_ssh_private_key_file: /home/ubuntu/.ssh/terraform-yc
    node-2:
      ansible_host: $netologyPriv2
      ip: $netologyPriv2
      ansible_user: ubuntu
      ansible_ssh_private_key_file: /home/ubuntu/.ssh/terraform-yc
    node-3:
      ansible_host: $netologyPriv3
      ip: $netologyPriv3
      ansible_user: ubuntu
      ansible_ssh_private_key_file: /home/ubuntu/.ssh/terraform-yc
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
EOF
"
+++

Шаг 5. Проверка доступности нод (ожидается 3 PONG):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "cd ~/kubespray && ~/kubespray-venv/bin/ansible all -i inventory/mycluster/hosts.yaml -m ping"
+++

Шаг 6. Запуск cluster.yml в фоне (15-40 мин):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "cd ~/kubespray && nohup ~/kubespray-venv/bin/ansible-playbook -i inventory/mycluster/hosts.yaml -b cluster.yml > ~/cluster.log 2>&1 < /dev/null & echo LAUNCHED"
+++

Шаг 7. Мониторинг (сам остановится на PLAY RECAP):

+++bash
while($true){ $r = ssh -i $netologyKey ubuntu@$netologyNode1 "ps aux | grep -c '[a]nsible-playbook' ; tail -1 ~/cluster.log ; grep 'PLAY RECAP' ~/cluster.log"; $r; if($r -match 'PLAY RECAP'){break}; Start-Sleep -Seconds 30 }
+++

Шаг 8. Проверка итога (успех: у всех нод failed=0 unreachable=0;
fatal в середине лога - ретраи и ignored, норма):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "grep -A 4 'PLAY RECAP' ~/cluster.log"
+++

Шаг 9. kubeconfig (kubeconfig_localhost в v2.26 выключен, artifacts пуст -
брать /etc/kubernetes/admin.conf) и установка kubectl + helm:

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "mkdir -p ~/.kube && sudo cp /etc/kubernetes/admin.conf ~/.kube/config && sudo chown ubuntu:ubuntu ~/.kube/config"
ssh -i $netologyKey ubuntu@$netologyNode1 "curl -sLO https://dl.k8s.io/release/v1.31.4/bin/linux/amd64/kubectl && chmod +x kubectl && sudo mv kubectl /usr/local/bin/kubectl"
ssh -i $netologyKey ubuntu@$netologyNode1 "curl -s https://get.helm.sh/helm-v3.16.4-linux-amd64.tar.gz | tar xz && sudo mv linux-amd64/helm /usr/local/bin/helm && rm -rf linux-amd64"
+++

Шаг 10. Критерии этапа (3 Ready, все поды Running, CrashLoopBackOff нет):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "kubectl get nodes -o wide"
ssh -i $netologyKey ubuntu@$netologyNode1 "kubectl get pods -A"
+++

Шаг 11. kubeconfig -> GitHub Secrets KUBECONFIG_B64 репозиториев diploma-k8s
и diploma-app: scp с node-1 в $env:TEMP\diploma-kubeconfig, затем
[Convert]::ToBase64String([IO.File]::ReadAllBytes(...)) | Set-Clipboard,
вставить в Secrets через веб-интерфейс. Секрет в чат и в репо не показывать.

Шаг 12. Скриншоты 23-01_2_* - по правилу раздела 11 снимаются после
успешного завершения этапа, в следующий заход этапа, с подтверждением
пользователя; после подтверждения сюда пишется строка, что скриншоты
сделаны и сохранены в отчёт.

Итог прогона (зафиксировано): terraform apply выполнен (7 ресурсов,
outputs получены), переменные сессии заданы из актуальных outputs.
Шаги 1-6 выполнены: ssh ок, ключ скопирован на node-1, пакеты и
Kubespray v2.26.0, venv, pip - Successfully installed, inventory
записан вручную и проверен, ansible ping - 3 SUCCESS/pong,
cluster.yml завершён, PLAY RECAP: failed=0 unreachable=0 у всех нод.
Шаги 9-11 выполнены: kubeconfig с node-1, kubectl v1.31.4 и
helm v3.16.4 на node-1, kubectl get nodes - 3 Ready (v1.30.4,
containerd), get pods -A - все Running, CrashLoopBackOff нет.
KUBECONFIG_B64 записан в Secrets diploma-k8s и diploma-app
(привязан к текущему кластеру, обновлять после каждого
пересоздания). Шаг 12: скриншоты сняты и сохранены в img\:
- 23-01_2_inventory_hosts - cat hosts.yaml: 3 ноды с приватными IP,
  node-1 в kube_control_plane и etcd, все 3 в kube_node
- 23-01_2_ansible_ping - ansible all -m ping: 3 ноды SUCCESS,
  ping: pong
- 23-01_2_cluster_recap - PLAY RECAP: failed=0 unreachable=0
  у всех трёх нод
- 23-01_2_kubectl_nodes - kubectl get nodes -o wide: 3 ноды Ready
- 23-01_2_kubectl_pods - kubectl get pods -A: все поды Running,
  CrashLoopBackOff нет
- 23-01_2_secret_diploma-k8s - Secrets репо diploma-k8s со строкой
  KUBECONFIG_B64 (значение скрыто)
- 23-01_2_secret_diploma-app - Secrets репо diploma-app со строкой
  KUBECONFIG_B64 (значение скрыто)
README отчёта дополнен разделом Этап 2, скриншоты этапов 1 и 2
оформлены относительными ссылками с подписями. Файлы скриншотов
на диске в формате .jpg - в ссылках README расширение .jpg.
Следующий сеанс: terraform apply, шаги 1-11 заново, обновление
KUBECONFIG_B64 в обоих репо (секреты протухли после destroy).


### УЧЕСТЬ!

- inventory_builder НЕ использовать: требует ruamel.yaml сверх requirements.txt,
  пишет в inventory/sample и назначает node-2 в control-plane; inventory правится вручную
- Фоновый запуск строго nohup ... > лог 2>&1 < /dev/null & ; если ssh-сессия
  всё равно висит - Ctrl+C, процесс на ВМ выживает
- pgrep -f самозахватывается (паттерн входит в его же командную строку) -
  проверять процессы через ps aux | grep -c '[a]nsible-playbook'
- Прогон cluster.yml предыдущего сеанса умер на этапе etcd (~12 мин, 277КБ лога):
  при смерти без recap - перезапуск той же командой, докачка образов ускоряет повтор
- apt на ВМ: sudo NEEDRESTART_MODE=a DEBIAN_FRONTEND=noninteractive apt install -y
- Долгие pip-установки в фоне: nohup ... > /tmp/pip-install.log 2>&1 < /dev/null &
- kubeconfig НЕ хранить в репо
- Скриншоты этапа 2 сняты и сохранены в img\: 
  23-01_2_inventory_hosts (вывод cat ~/kubespray/inventory/mycluster/hosts.yaml - 
  полный inventory с 3 нодами, node-1 в kube_control_plane и etcd, все 3 в kube_node), 
  23-01_2_ansible_ping (вывод ansible all -m ping - 3 ноды, SUCCESS, ping: pong).
- Дополнение этапа 2 (одноразово, при последнем прогоне cluster.yml):
  - В inventory создать group_vars/k8s_cluster/k8s-cluster.yml с
    переопределениями:
    supplementary_addresses_in_ssl_keys: публичный статический IP node-1
    из outputs apply (kubectl с десктопа напрямую по kubeconfig, без
    ssh-обёртки)
    helm_enabled: true (helm ставится тем же прогоном cluster.yml, ручная
    установка helm из шага 9 отменяется)
    ingress_nginx_enabled: true
    ingress_nginx_host_network: true
  - План этапа 4 исправлен: Service type LoadBalancer НЕ используется
    (нет cloud-controller для ЯО, LB зависнет в Pending); приложение и
    Grafana открываются по IP воркера на порту 80 через ingress-nginx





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
- Секреты втыкаются в GitHub на том этапе, где потребляются
  (DOCKERHUB_* - этап 3, SA-ключ - этап 4)
- env.ps1 - локальный запуск TF на десктопе; Secrets - тот же SA-ключ для CI-runner'а


### ПРОЦЕСС
- Статус: В ПРОЦЕССЕ (сборка и пуш образа подтверждены, остался критерий
  отдачи страницы)
- Репо diploma-app создан (public, без README/gitignore/license), наличие
  подтверждено; файлы: index.html, nginx.conf, Dockerfile (nginx:stable-alpine),
  .github/workflows/build.yml (workflow_dispatch, build-push-action,
  тег ${{ secrets.DOCKERHUB_USERNAME }}/diploma-app:latest)
- Secrets репо: DOCKERHUB_USERNAME, DOCKERHUB_TOKEN (подтверждены)
- Workflow build-and-push: run #1 Success, образ nmodonov/diploma-app:latest
  в DockerHub подтверждён (проверка через hub.docker.com API)
- Остался критерий этапа: образ отдаёт страницу (kubectl run тестового пода
  с образом + port-forward, docker на нодах отсутствует)
- KUBECONFIG_B64 - секрет кластера, в этом этапе не фиксируется: обновляется
  при каждом пересоздании кластера (этап 2, шаг 11)
- Критерий этапа (образ отдаёт страницу): docker на нодах отсутствует (containerd),
  проверять через kubectl run тестового пода с образом + port-forward, либо
  любой другой способ вне кластера



## 9. Этап 4. Мониторинг + деплой (репо diploma-k8s)

### ПЛАН
- helm install kube-prometheus-stack
- Grafana наружу: Service type=LoadBalancer (проще, без Ingress-контроллера);
  задание требует Ingress - при придирке добавляем ingress-nginx и Ingress
- Приложение: Deployment (replicas 2) + Service LoadBalancer port 80
- CI/CD-terraform workflow в diploma-tf: plan на PR, apply на merge в main,
  креды ЯО - SA JSON key в Secrets
- Критерий: Grafana открывается и показывает дашборды K8s, приложение
  открывается по IP LB, в Actions есть успешный apply
- Статус: НЕ НАЧАТ

### ПРОЦЕСС
- Репо diploma-k8s создан (public, пустой, без README/gitignore/license), наличие подтверждено
- Secret KUBECONFIG_B64 записан в diploma-k8s; секрет привязан к текущему
  кластеру и обнуляется при destroy - после каждого пересоздания кластера
  обновлять заново (этап 2, шаг 11)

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
- Скриншоты этапа снимаются НЕ во время выполнения этапа, а после его
  успешного завершения, во время следующего выполнения этого этапа.
  Ассистент перечисляет список снимков этапа, пользователь подтверждает
  получение скриншотов, после этого в разделе этапа кэша пишется строка,
  что скриншоты сделаны и сохранены в отчёт.
- Имена скриншотов ассистент выдаёт БЕЗ расширения (.png/.jpg не писать), 
  каждое имя - отдельным блоком кода (в интерфейсе есть кнопка Скопировать). 
- Скриншоты этапа 2 сняты с расширением .jpg - привести img\ к единому виду (пересохранить в .png по правилу раздела 2).
- Имена скриншотов ассистент выдаёт БЕЗ расширения, каждое имя - отдельным блоком кода 
  (в интерфейсе есть кнопка Скопировать).
- ПЛАН БЛИЖАЙШЕГО СЕАНСА (текущая работа, весь проект, выполнять строго по порядку,
  действует ОДНОКРАТНО: после подтверждения выполнения всех пунктов блок плана
  целиком удаляется из кэша):
  1. Правка diploma-tf: в vms.tf добавить 3 ресурса yandex_vpc_address
     (тип STATIC, зоны ru-central1-a/e/d) и привязать их к node-1/2/3.
     terraform apply -auto-approve пересоздаст ВМ (смена nat_ip форсирует
     replace) - это принято. Записать новые outputs (IP изменятся).
  2. Полный этап 2 по шагам 1-11 кэша, ПОСЛЕДНИЙ раз:
     - шаг 4 (inventory) дополнить созданием
       group_vars/k8s_cluster/k8s-cluster.yml:
       supplementary_addresses_in_ssl_keys: [публичный статический IP
       node-1 из outputs], helm_enabled: true, ingress_nginx_enabled: true,
       ingress_nginx_host_network: true
     - helm вручную из шага 9 НЕ ставить (ставит cluster.yml)
  3. KUBECONFIG_B64 в Secrets diploma-k8s и diploma-app - финальная версия,
     после stop/start ВМ не протухает
  4. Скриншоты: 23-01_2_secret_diploma-k8s и 23-01_2_secret_diploma-app
     (страница Secrets со строкой KUBECONFIG_B64, значение скрыто) -
     перезаписать существующие в img\, имена без расширения
  5. В конце сеанса: yc compute instance stop всех трёх нод, НЕ destroy
     (destroy - только после защиты диплома)
  - Долгие операции этапа 2: cluster.yml 15-40 мин, pip 3-5 мин -
    соблюдать правило напоминаний из раздела 6




## 12. Ссылки и ресурсы
пример выполнения заданий
https://github.com/irbis36/FOPS-35-gitlab-hw/tree/main/diplom