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
  - Все команды выдаются ТОЛЬКО в готовом виде, с реальными параметрами.
  - Плейсхолдеры (<путь>, <замени> и т.п.) в командах запрещены.
  - Если параметр неизвестен - сначала уточняю его у Заказчика, и только потом даю команду.
  - Команда отправляется, только когда она целиком готова к запуску.
  - Созданные репозитории явно прописываются в кэше (имя, видимость, содержимое
    на момент создания). Если репозиторий в кэше явно не прописан - он не создан
    или его наличие не подтверждено. Ассистент не считает репозиторий существующим
    без такой записи.
- До сдачи диплома (ориентировочно 3-6 дней) ресурсы облака НЕ уничтожаются.
  В конце каждого сеанса ВМ ОСТАНАВЛИВАЮТСЯ (yc compute instance stop по всем
  трём нодам), в начале следующего сеанса запускаются (yc compute instance
  start) и кластер поднимается сам. terraform destroy - только ПОСЛЕ защиты
  диплома
- ФОРМАТ КЭША И ОТВЕТОВ С ТЕКСТОМ КЭША (обязательно, не игнорировать):
  - Файл кэша - обычный markdown. Блоки команд и кода внутри файла кэша
    пишутся ТОЛЬКО через ограждение +++, пример:
    строка +++, следующая строка bash, дальше команды, закрывающая строка +++.
    Три обратные кавычки внутри файла кэша запрещены.
  - Когда ассистент присылает готовый текст для вставки в кэш, он оформляет
    его в сообщении как ОДИН общий блок в трёх обратных кавычках:
    открывающая тройная кавычка перед текстом, закрывающая после текста.
    Внутри этого общего блока блоки кода выглядят так же, как в файле:
    ограждение +++bash, команды, закрывающая +++. Изменять их на обратные
    кавычки запрещено - текст между тройными кавычками копируется в кэш
    как есть.
  - Три обратные кавычки в сообщении ассистента допустимы ТОЛЬКО в одном
    случае: для закрытия ранее открытых. То есть ровно одна пара: открытие
    общего блока перед текстом кэша и закрытие после него. Никаких вложенных
    или дополнительных блоков в трёх кавычках быть не может.
  - Текст для кэша предоставляется ТОЛЬКО целыми неразрывными блоками, каждый
    копируется целиком - пользователю запрещено делить блок на части. Блоков
    может быть несколько.
  - Замена существующего текста кэша оформляется двумя целыми блоками: сначала
    целиком удаляемый фрагмент, затем целиком фрагмент на его место. Опираться
    можно только на текст, реально присутствующий в кэше.
  - Ориентир ширины строки в тексте кэша - до 90 символов, строки не рубить
    слишком коротко.
  - ПРАВИЛО КЛИКАБЕЛЬНОСТИ: чтобы сделать текст копируемым одним кликом,
    заключить его в одиночные обратные кавычки. Символ обратной кавычки в сам
    файл кэша запрещён - правило действует только для сообщений ассистента.
- IP и любые изменяемые от apply к apply значения в команды НЕ хардкодятся.
  Все команды выполняются в PowerShell, значения задаются переменными
  сессии с префиксом netology (пример: $netologyNode1) из актуальных
  outputs. Переменные живут только в текущей сессии. Если ассистент не знает
  актуальных значений - они берутся из outputs последнего apply, а не из
  кэша и не из прошлых сессий.
- Самопроверка актуальности (обязательно, вместо ручной фиксации каждого
  изменения): ассистент сам проверяет перед использованием и в начале сеанса:
  - существование репозиториев и секретов, нужных текущему этапу
  - актуальность секретов, привязанных к живым ресурсам
    (KUBECONFIG_B64 - после каждого пересоздания кластера)
  - результаты workflow (зелёность ранов, наличие образа в registry)
  - актуальность облачных ресурсов (terraform outputs, состояние ВМ)
  Разовые проверки (что-то успешно прошло/проверено) в кэш не пишутся.
  В кэш пишутся только устойчивые состояния: создано, удалено, изменено,
  подтверждено. Устаревшие строки кэша обновляются при обнаружении.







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
  yc resource-manager folder add-access-binding (см. команду выше).
- Роль container-registry.admin у SA не нужна (registry - DockerHub).
- РЕШЕНИЕ ПО БАЛАНСУ (принято):
  - Сдача диплома ориентировочно через 3-6 дней, расходы считать на 1-2 недели
  - Кластер живёт до защиты, terraform destroy только после защиты
  - Между сеансами ВМ останавливаются (stop), в начале следующего сеанса
    запускаются (start) и кластер поднимается сам
  - Грубая оценка по фактическому биллингу аккаунта: 3 ВМ RUNNING примерно
    450 руб/сутки; 3 ВМ STOPPED плюс 3 статических IP примерно 70 руб/сутки.
    Экономия остановки существенна - останавливать
  - Остановка без статических IP бессмысленна: эфемерный IP меняется после
    stop/start, inventory и kubeconfig протухают. Поэтому статические IP
    добавляются в Terraform (см. Этап 1)
  - Фактическое потребление пока покрыто грантом (expense = 0), остаток
    гранта проверять в консоли биллинга
  - Последовательность ближайшего сеанса:
    1) правка TF: статические IP плюс привязка к ВМ, terraform apply
       -auto-approve (ВМ пересоздаются: смена nat_ip форсирует replace,
       принимается), outputs обновить
    2) полный этап 2 по шагам 1-11 последний раз, с group_vars из дополнений
       Этапа 2, helm вручную не ставить
    3) KUBECONFIG_B64 в diploma-k8s и diploma-app - финальный, после
       stop/start не протухает
    4) скриншоты секретов
    5) в конце сеанса stop всех трёх ВМ, НЕ destroy
  - Последующие сеансы: start ВМ, дождаться kubectl get nodes Ready,
    работать, в конце сеанса stop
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