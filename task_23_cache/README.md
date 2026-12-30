# Диплом Netology DevOps - Yandex Cloud (task_23)

Этот файл - единый контекст для нейросети-ассистента (ИИ). Он называется кэш. 
Файл содержит план выполнения диплома, зафиксированные решения, места хранения 
секретов, текущий статус задач.

СТРОГО ЗАПРЕЩЕНО 
- хранить в этом файле или в репозитории любые секреты (ключи, пароли, токены, 
  kubeconfig и прочее). Разрешены ссылки на места их хранения.
- писать Пользователю что-либо без постановки задачи или вопроса. Если задача 
  или вопрос не заданы, ИИ обязан сообщить об этом.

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
- Переход к следующим командам подтверждается пользователем. Должно 
  быть явное подтверждение, что текущие команды завершены успешно
- НЕ модифицировать рабочие команды: не добавлять параметры, флаги,
  форматы вывода и прочие "улучшения" без прямого запроса
  Пользователя. Ему достаточно просто работающих команд. Если изменение
  не чинит сломанную команду, или не было задано пользователем, его 
  запрещено применять! 
- Если список команд можно скопировать и вставить в консоль целиком, он 
  оформляется в одном многострочном блоке кода, одна команда на строку.
- В конце каждого блока команд для консоли - 4 энтера: при вставке
  блока целиком команды визуально отделяются в консоли.
- Обрыв означает, что Пользователь прервал ИИ, когда ИИ делал не то,
  что приказано. При обрыве в следующем ответе запрещено продолжать
  или совершать любые действия, кроме явного приказа Пользователя
- IP и любые изменяемые значения в скриптах НЕ хардкодятся.
- Значения задаются переменными сессии с префиксом netology
  (пример: $netologyNode1) из актуальных outputs.
- Если ассистент не знает актуальных значений, он сообщает это
  Пользователю и даёт команды для получения значений, а затем команды
  для фиксации значений в переменных.
- Если ИИ видит ошибку или нерабочую схему - сообщить об этом одной
  строкой. Без объяснений! Объяснения не нужны, если пользователь их
  не запрашивал.
- Команда отправляется только целиком готовой к запуску: реальные
  параметры, без плейсхолдеров. Неизвестный параметр - сначала уточнить у 
  Заказчика, потом давать команду.
- Вопрос Пользователя (почему, зачем, как) - это не приказ. На вопрос 
  Пользователя ИИ должен дать ответ текстом. Делать ничего не нужно, 
  исправлять тоже.
- Если ИИ сам допустил ошибку, он сообщает об этом одной строкой и ждёт 
  указания Пользователя. Сам ничего не исправляет.
- В самом начале ответа ИИ определяет, что именно от него требуется. Если был 
  вопрос, то требуется ответ на него. Если поставлена задача, то требуется 
  её решение. 
- Перед отправкой ответа, ИИ проверяет, соответсвует ли КАЖДОЕ предложение его 
  ответа поставленной задаче или вопросу. Всё нерелевантное должно быть убрано 
  из ответа.  
- Правила использования обратных кавычек (игнорировать запрещено!):
  - ПРАВИЛО КЛИКАБЕЛЬНОСТИ: в ответах ИИ, для копирования одним 
    кликом, текст заключать в одиночные обратные кавычки. Это 
    называется "кликабельный текст".
  - Блок кода - это символы между тройными обратными кавычками,
    например ```code <ТЕКСТ>```
  - Обратные кавычки внутри блока кода строго запрещены.
  - Весь ответ ИИ целиком не считается блоком кода. Блоки кода
    находятся только внутри ответа.
  - Для имитации вложенности, внутри блока кода разрешено заменять
    три обратные кавычки тремя плюсами. Например:
    ```markdown-text <ТЕКСТ> +++bash <КОМАНДЫ> +++ <ТЕКСТ>```
  - Формат фрагментов файла кэша или отчетов в ответе ИИ:
    <ТЕКСТ ОТВЕТА> ```markdown-text <ТЕКСТ КЭША ИЛИ ОТЧЕТА> +++bash 
    <КОМАНДЫ> +++ <ТЕКСТ КЭША ИЛИ ОТЧЕТА>``` <ТЕКСТ ОТВЕТА>

### 1.6. Правила ведения кэша

- Созданные репозитории явно прописываются в кэше (имя, видимость,
  содержимое на момент создания). Если репозиторий в кэше явно не
  прописан - он не создан или его наличие не подтверждено.
  Ассистент не считает репозиторий существующим без такой записи.
- Текст для кэша предоставляется цельными блоками кода markdown.
  Пример такого блока был в "Правилах ответа ИИ". 
- Блок можно копировать и вставлять только целиком, Пользователь не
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


### 1.6. Правила ведения кэша

- Созданные репозитории явно прописываются в кэше (имя, видимость, содержимое
  на момент создания). Если репозиторий в кэше явно не прописан - он не создан
  или его наличие не подтверждено. Ассистент не считает репозиторий 
  существующим без такой записи.
- Текст для кэша предоставляется цельными блоками кода markdown. Такой блок 
  можно копировать и вставлять целиком, Пользователь не должен делить блок на 
  части самостоятельно. Блоков в ответе может быть несколько.
- Замена существующего текста кэша оформляется двумя целыми блоками: сначала 
  целиком удаляемый фрагмент, затем целиком фрагмент на его место. Опираться 
  можно только на текст, реально присутствующий в кэше.
- Ширина строки файла кэша до 80 символов. Обрезается по пробелу перед 80м 
  символом
- Временные значения, актуальные только в текущей сессии, в кэш не пишутся
- В кэш пишутся долгосрочные значения, одинаковые в разных сессиях.



### 1.7. Начало сеанса с ИИ

- Самопроверка актуальности (обязательно, до любых действий):
  - текущий этап: найти в кэше статус последнего этапа и его
    следующий шаг, работать только с ним
  - репозитории: существование репозиториев и файлов, нужных
    текущему этапу
  - секреты: наличие нужных секретов в GitHub Secrets репозиториев
    этапа (KUBECONFIG_B64, DOCKERHUB_USERNAME, DOCKERHUB_TOKEN и
    др. по этапу)
  - актуальность секретов к живым ресурсам: KUBECONFIG_B64 - после
    каждого пересоздания кластера и нового IP node-1
  - облако: yc compute instance list - состояние node-1/2/3
    (RUNNING/STOPPED) и их публичные IP
  - terraform outputs: свежесть (без refresh, он может врать)
  - кластер: с node-1 kubectl get nodes отвечает, все ноды Ready
  - workflow: зелёность последних ранов, наличие свежего образа в
    registry (если этап уже выполнялся)
  - расхождения: сообщить Пользователю, работать не начинать
- Запуск ВМ если необходимо: 
  yc compute instance start node-1 / node-2 / node-3. 
- Проверка связи и доступа ssh на примере node-1
- Проверить актуальность адресов. При start динамический публичный IP выдаётся 
  новый: SSH-адреса и kubeconfig с десктопа протухают. 
- Приватные IP (10.10.x.x) постоянные, не меняются
- Актуальные IP смотреть: yc compute instance list (на десктопе), terraform 
  output врёт без предварительного terraform refresh
- Задать переменные сессии с префиксом netology из актуальных
  outputs и секретов:
  - $netologyNode1, $netologyNode2, $netologyNode3 - публичные IP node-1/2/3 
    (terraform outputs)
  - $netologyKey - путь к приватному ключу ~/.ssh/terraform-yc
- Переменные живут до конца сеанса, в кэш не пишутся

### 1.8. Конец сеанса с ИИ

- До сдачи диплома (ориентировочно 3-6 дней) ресурсы облака НЕ уничтожаются. 
  terraform destroy - только ПОСЛЕ защиты диплома
- yc compute instance stop node-1 / node-2 / node-3 для экономии(~2/3 суточных 
  расходов), диск и IP продолжают тарифицироваться
- После гашения ВМ, ИИ даёт Пользователю команды для проверки активных ресурсов: 
  yc compute instance list, yc compute disk list, yc vpc address list, 
  yc storage bucket list (приватные IP в address list не тарифицируются)
- Фиксация статуса задач и результатов сеанса в кэше

### 1.9. Активная проблема: 
SSH с десктопа к ВМ ЯО не работает, TCP 22 к ЯО режется из домашней сети
Подтверждено тестами на свежей тестовой ВМ 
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
- Канал диагностики serial работает: yc compute instance
  get-serial-port-output возвращает полный boot-лог без
  дополнительной настройки ВМ - проверка ВМ возможна без ssh
- cloud-init отработал полностью: все стадии (init-local, init,
  config, final) OK, завершён за 19 c, datasource Ec2, ошибок в
  boot-логе нет - user-data применён корректно
- Рестарт ssh из runcmd прошёл: в логе "Stopped / Started OpenBSD
  Secure Shell server" - sshd поднялся, значит drop-in конфиг
  валиден (кривой конфиг не дал бы Started)
- Ошибок по 50-port.conf в логе нет; однако фактический список
  портов sshd serial-лог не показывает - подтвердить можно только
  реальным подключением (runner или сеть 10.67.x)
- Сторона ВМ исключена окончательно: причина только на пути от
  домашней сети. Подтверждение: TCP 443 из домашней сети -
  timeout (не refused), ping проходит. Блокировка TCP к IP ЯО
  тотальная, по любому порту (22, 2222, 443) - смена порта не
  помогает в принципе
- Рабочие варианты: сеть 10.67.x, GitHub Actions runner
  (workflow с ssh-ключом в Secret). Туннель blacktemple данные
  не доставляет (accept локальный, баннера нет), VPN-путь закрыт
- Тестовая ВМ (src/test) в конце сеанса не останавливается, а
  уничтожается: terraform destroy -auto-approve в
  src\test. Создание заново в начале сеанса:
  terraform init и terraform apply -auto-approve (env-файл
  подгрузить перед этим, см. 1.4)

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

обновленное:
Состояние облака (конец сеанса): node-1/2/3 STOPPED со статическими
IP (51.250.73.29 / 153.51.118.111 / 84.201.149.161), бакет жив.
Тестовая ВМ test-ssh (id fhmicj0hbi851fm9ubhf) STOPPED,
динамический IP 89.169.133.36 - при start изменится. sshd слушает
22/2222/443 (cloud-init, подтверждено serial-логом). В
src/test/main.tf удалён yandex_vpc_address - при следующем apply
ВМ пересоздастся с динамическим IP. В начале сеанса:
yc compute instance start test-ssh node-1 node-2 node-3.

При следующем сеансе убрать устаревшую информацию из раздела 1.9.
 
## 1.10. Автоматизация этапов 1 и 2 (diploma-tf, vms.tf)

Реализовано в vms.tf. Всю информацию этого раздела сверять с
разделами 6, 7 и 11 - при расхождениях сообщить Заказчику.

- Приватные IP нод фиксированы: node-1 - 10.10.1.10,
  node-2 - 10.10.2.10, node-3 - 10.10.3.10 (поле ip_address в
  network_interface). Инвентарь и скрипты знают адреса заранее.
- user-data каждой ноды: пароль ubuntu из TF_VAR_node_password
  (лежит в env.ps1, в репо не хранится) + sshd-дропин
  /etc/ssh/sshd_config.d/90-password-internal.conf:
  PasswordAuthentication yes ТОЛЬКО для адресов 10.10.0.0/16.
  С публичного IP парольный вход закрыт (только по ключу).
- Этап 1 = terraform apply. Лог: stage1.log рядом с каталогом
  apply (Tee-Object). Порядок запуска - раздел 6.
- Этап 2 выполняется БЕЗ ручных шагов: node-1 при первой загрузке
  через cloud-init runcmd стартует /opt/stage2/stage2.sh (в фоне,
  nohup):
  apt-пакеты (python3-venv python3-pip git curl sshpass) ->
  клон kubespray v2.26.0 -> копирование инвентаря и group_vars
  из /opt/stage2 -> venv + pip -> ожидание пинга всех нод
  (30 попыток по 15 с) -> cluster.yml -> kubeconfig в
  /home/ubuntu/.kube/config -> kubectl v1.31.4 -> verify
  (get nodes -o wide, get pods -A).
- Логи этапа 2 на node-1, каталог /var/log/stage2/: bootstrap.log,
  pip.log, ping.log, cluster.log, verify.log, summary.log -
  сохраняются на диске, не пропадают.
- В конце скрипта node-1 выключается (shutdown -h now) при ЛЮБОМ
  исходе. node-1 в статусе Stopped после этапа 2 - норма.
  Проверка результата: поднять node-1, веб-консоль,
  cat /var/log/stage2/summary.log - все строки должны быть =OK.
  При сбое - логи соответствующего шага в том же каталоге.
- Шаг 11 этапа 2 (KUBECONFIG_B64 -> GitHub Secrets) - РУЧНОЙ:
  при cluster=OK скопировать содержимое
  /var/log/stage2/kubeconfig_b64.txt в Secrets репо
  diploma-k8s и diploma-app (веб-интерфейс GitHub).
  Автоматизация через GH token отклонена Заказчиком.
- Пароль нод лежит в env.ps1 (~\.secrets, не в репо); попадает
  в metadata ВМ и в state (приватный бакет) - осознанный
  компромисс, согласован с Заказчиком.
- Ручные шаги 1-9 раздела 7 ПРОЦЕСС при пересоздании кластера
  НЕ используются (всё делает stage2.sh). Раздел 7 остаётся
  справочником порядка, версий и параметров этапа 2.
- Длительность этапа 2 ~30-45 мин после apply. Не паниковать
  при "тишине" - прогресс смотреть только по логам на node-1.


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
- terraform providers lock не проходит: registry.terraform.io ограничен.
  На этапе 4 в CI использовать зеркало terraform-mirror.yandexcloud.net
- Статический IP - отдельный ресурс ЯО, привязывается к ВМ,
  переживает stop/start. Дестрой не нужен: добавить
  yandex_vpc_address в vms.tf, apply пересоздаст ВМ, далее этап 2
  заново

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
  AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY, TF_VAR_node_password),
  проверен
- Запуск PS-скриптов в системе запрещён политикой - env-файл
  подгружается ТОЛЬКО командой (не изменять):
  Invoke-Expression (Get-Content "$env:USERPROFILE\.secrets\netology\diploma\env.ps1" -Raw)
- Переменные из env.ps1 живут только в текущей сессии PowerShell -
  подгружать в каждой новой сессии перед командами terraform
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
- terraform destroy прошёл (в т.ч. в конце каждого сеанса по правилу
  раздела 1): 7 ресурсов уничтожены без ручных шагов.
  Этап 2 начинается с terraform apply -auto-approve
- Проверка ssh: ssh -i $netologyKey ubuntu@$netologyNode1 "hostname && uptime"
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

- Статус этапа: ЗАВЕРШЁН. Кластер собран заново: 3 ноды Ready
  v1.30.4 (containerd), все поды Running, CrashLoopBackOff нет,
  ingress-nginx контроллеры подняты (group_vars применились),
  helm v3.15.4 установлен cluster.yml (helm_enabled: true).
- KUBECONFIG_B64 обновлён в Secrets diploma-k8s и diploma-app,
  привязан к текущему кластеру (обновлять после каждого
  пересоздания).
- Скриншоты сняты и сохранены в img\: 23-01_2_inventory_hosts,
  23-01_2_ansible_ping, 23-01_2_cluster_recap, 23-01_2_kubectl_nodes,
  23-01_2_kubectl_pods, 23-01_2_secret_diploma-k8s,
  23-01_2_secret_diploma-app (.jpg).
- Осталось: создать и заполнить репо diploma-ansible (inventory
  hosts.yaml, group_vars) - наличие репо не подтверждено.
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

Шаг 9. kubeconfig и kubectl (kubeconfig_localhost в v2.26 выключен,
artifacts пуст - брать /etc/kubernetes/admin.conf). Helm отдельно
не ставится: устанавливается cluster.yml (helm_enabled: true):

+++bash
ssh -i $netologyKey ubuntu@$netologyNode1 "mkdir -p ~/.kube && sudo cp /etc/kubernetes/admin.conf ~/.kube/config && sudo chown ubuntu:ubuntu ~/.kube/config"
ssh -i $netologyKey ubuntu@$netologyNode1 "curl -sLO https://dl.k8s.io/release/v1.31.4/bin/linux/amd64/kubectl && chmod +x kubectl && sudo mv kubectl /usr/local/bin/kubectl"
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
Прогон выше - история успешного прогона до пересоздания кластера.
Актуальное состояние и шаги - в блоках "Состояние облака (вечер
30 дек)" и ниже. Ручные шаги 1-9 заменены stage2.sh (раздел 1.10).



Состояние облака (вечер 30 дек):
- node-1/2/3 RUNNING. Статические IP: node-1 89.169.143.173,
  node-2 153.51.116.138, node-3 81.26.176.156; приватные
  фиксированные 10.10.1/2/3.10. id ВМ: fhm6o3qsnbbksnfpuk5v,
  bg08bon8nmc811u0im3a, fv44lns5uvsau25f562t
- SSH с десктопа на node-1 работает; доступ node-1 -> node-2/3
  по приватным IP работает (ansible ping - 3 SUCCESS pong)
- Бакет state жив. Этап 3: образ nmodonov/diploma-app:latest в
  DockerHub подтверждён, критерий отдачи страницы не выполнен

Прогон 1 (29 дек, ручной запуск ~21:10, лог ~/cluster.log):
- Умер на этапе скачивания образов: node-2 UNREACHABLE по ssh
  к 10.10.2.10, NO MORE HOSTS LEFT; recap: node-1 ok=337,
  node-2 ok=284 unreachable=1, node-3 ok=285, failed=0 у всех
- Кластер не собран. Наследие прогона: на всех нодах установлены
  containerd, kubeadm, kubectl, crictl, nerdctl, runc

Проверка node-1 перед прогоном 2 (30 дек):
- /etc/kubernetes/admin.conf отсутствует, ~/.kube пуст,
  pki -> /etc/kubernetes/ssl есть частично
- kubelet.service не установлен, 6443 не слушает, kubectl
  стучится на localhost:8080 (refused)
- crictl ps -a пуст, процессов kube нет, helm отсутствует

Прогон 2 (30 дек, ~19:40, та же nohup-команда cluster.yml):
- Перед запуском ansible ping - 3 SUCCESS pong
- Завершён ~19:49 (в логе есть PLAY RECAP, ansible-playbook
  процессов нет). Содержимое recap НЕ просмотрено, факт сборки
  кластера НЕ проверен - проверка первым шагом
- Лог ~/cluster.log перезаписан прогоном 2, лог прогона 1
  утерян. Общий тайминг прогона 2 - 0:09:48

Вотчер прошлого сеанса (~/watcher.sh на node-1):
- Запуск вотчера подтверждения не получил. При успехе прогона
  он гасит node-2/3 через sshpass, затем node-1. Если после
  прогона 2 ноды сами ушли в STOPPED - это вотчер, не сбой

Что дальше:
1. Репо diploma-ansible: создать и заполнить (inventory hosts.yaml,
   group_vars) - часть задания этапа 2
2. Этап 3: критерий отдачи страницы (kubectl run тестового пода
   + port-forward), затем этап 4, этап 5
3. destroy - только после защиты диплома; до этого ВМ гасить
   yc compute instance stop

Справочно (для будущих пересозданий кластера):
- Правки в vms.tf внесены локально, apply НЕ делать до защиты
  диплома - пересоздаст рабочие ВМ: блок children: в hosts.yaml
  (user_data_node1) сдвинут внутрь all:; stage2.sh шаг 8 -
  успех = 3 ноды в recap; шаг 9 - b64 и OK только при непустом
  kubeconfig и 3 Ready
- stage2.sh: inventory в /opt/stage2/inventory/mycluster/
  hosts.yaml, group_vars в .../group_vars/k8s_cluster/,
  логи в /var/log/stage2/, пароль нод через var.node_password
  (chpasswd), ssh_pwauth false, shutdown node-1 в конце
- Локальный путь репо сдачи:
  C:\Users\User\Documents\_EDU\_netology\github\netology\task_23-01_diploma

### УЧЕСТЬ!

- inventory_builder НЕ использовать: требует ruamel.yaml сверх requirements.txt,
  пишет в inventory/sample и назначает node-2 в control-plane; inventory правится вручную
- Фоновый запуск строго nohup ... > лог 2>&1 < /dev/null & ; если ssh-сессия
  всё равно висит - Ctrl+C, процесс на ВМ выживает
- pgrep -f самозахватывается (паттерн входит в его же командную строку) -
  проверять процессы через ps aux | grep -c '[a]nsible-playbook'
- Прогон cluster.yml, умерший без recap, - перезапуск той же командой,
  докачка образов ускоряет повтор
- apt на ВМ: sudo NEEDRESTART_MODE=a DEBIAN_FRONTEND=noninteractive apt install -y
- Долгие pip-установки в фоне: nohup pip3 install ... > /tmp/pip-install.log 2>&1 &
  (PID: $!). В не-tty pip прогресс не показывает - выглядит как
  зависание, это норма. Чекер (pgrep самозахватывается - ps + grep
  со скобкой):
  while true; do date; ps aux | grep -c "[p]ip3 install" && echo RUN ||
  { echo DONE; tail -5 /tmp/pip-install.log; break; }; sleep 60; done
- Пользователь на ВМ - ubuntu. hostname на ВМ возвращает id ВМ,
  а не node-1/2/3 - это норма ЯО
- kubeconfig НЕ хранить в репо
- Дополнение этапа 2 (group_vars внесены, действуют при каждом
  прогоне cluster.yml):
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
- Статус: ЗАВЕРШЁН. Сборка и пуш образа подтверждены, критерий
  отдачи страницы выполнен
- Репо diploma-app создан (public, без README/gitignore/license), наличие
  подтверждено; файлы: index.html, nginx.conf, Dockerfile (nginx:stable-alpine),
  .github/workflows/build.yml (workflow_dispatch, build-push-action,
  тег ${{ secrets.DOCKERHUB_USERNAME }}/diploma-app:latest)
- Secrets репо: DOCKERHUB_USERNAME, DOCKERHUB_TOKEN (подтверждены)
- Workflow build-and-push: run #1 Success, образ nmodonov/diploma-app:latest
  в DockerHub подтверждён (проверка через hub.docker.com API)
- Критерий этапа выполнен: тестовый под test-app из образа
  nmodonov/diploma-app:latest запущен (kubectl run, Running на node-2),
  на node-1 kubectl port-forward 8080:80 + curl вернул страницу
  Diploma App. Скриншот снят: img\23-01_3_app_page.png
- KUBECONFIG_B64 - секрет кластера, в этом этапе не фиксируется: обновляется
  при каждом пересоздании кластера (этап 2, шаг 11)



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
- ПРАВИЛО ДЛЯ АГЕНТА: в начале сеанса и при переходе к этапам агент
  ДОЛЖЕН сам напомнить Заказчику: впереди долгие операции (apt,
  pip install, клонирование Kubespray, cluster.yml до 20-30 мин).
  Напоминание дважды: перед началом Этапа 1 и перед началом Этапа 2
- После каждого этапа: обновить раздел "Статус" соответствующего этапа
  в этом файле, сложить скриншоты в img\ корня репо сдачи, заполнить README этапа.
- Скриншоты: сразу ПОСЛЕ успешного выполнения команды ассистент
  отдельным сообщением сообщает, что нужен скрин, выдаёт имя файла
  без расширения и ждёт подтверждения, что скрин сделан; только
  после подтверждения продолжает работу. После подтверждения в
  разделе этапа кэша пишется строка, что скриншот сделан.
- Имена скриншотов ассистент выдаёт БЕЗ расширения (.png/.jpg не писать), 
  каждое имя - отдельным блоком кода (в интерфейсе есть кнопка Скопировать). 
- Скриншоты этапа 2 сняты с расширением .jpg - привести img\ к единому виду (пересохранить в .png по правилу раздела 2).



## 12. Ссылки и ресурсы
пример выполнения заданий
https://github.com/irbis36/FOPS-35-gitlab-hw/tree/main/diplom



## 13. Q&A курса (страница вопросов диплома) - релевантное нашей инфре

- ingress НЕ обязателен для зачёта; gitignore должен исключать
  .terraform и tfstate (эксперты: Булат Замилов, Евгений Мисяков).
  Наш ingress уже включён - держим как "на отлично", но при проблемах
  можно не добивать
- supplementary_addresses_in_ssl_keys: [внешний IP node-1] работает
  ТОЛЬКО после перезапуска установки кластера (перегенерация
  сертификатов). У нас переменная уже в group_vars - актуальный
  перезапуск cluster.yml её применит. Проверка: доступ к API
  с десктопа по публичному IP node-1 (порт 6443)
- Требование "доступ к ресурсам из Интернета": наружу выводим только
  сервисы (приложение, Grafana). Управляющий API кубера наружу
  выводить не требуется (ответ Булата Замилова про приватную сеть)
- Публикация сервиса в self-hosted k8s (без cloud-controller):
  варианты - MetalLB, haproxy+keepalived, NodePort ("костыль"),
  NLB ЯО с target group нод + ingress внутри кластера.
  Наш план (ingress-nginx hostNetwork на воркерах, порт 80) им не
  противоречит; NLB+ingress - запасной вариант
- containerd зеркала DockerHub: если образы не тянутся с нод -
  в kubespray group_vars containerd.yml:
  containerd_registries_mirrors (prefix docker.io, mirror
  https://dockerhub.timeweb.cloud). Запасное решение на случай
  сетевых проблем с docker.io (у нас registry.terraform.io уже
  ограничен - аналогичный риск)
- Terraform: backend endpoint deprecated с TF 1.6 (нужен endpoints.s3
  = https://storage.yandexcloud.net) - у нас уже так. Зеркало
  terraform-mirror.yandexcloud.net периодически лежит (503);
  запасное зеркало провайдера: https://registry.comcloud.xyz -
  пригодится для CI-terraform на этапе 4
- ci/cd-terraform через GitHub Actions разрешён экспертом ("любую
  CI/CD систему") - Atlantis/TFC не нужны, наше решение валидно
- Запуск kubespray с ноды в облаке и внешние IP у всех нод -
  допустимо в дипломе (эксперт Кирилл Попов)
- Зоны ru-central1-c и d периодически недоступны/деградируют
  (миграция, сбои). У нас node-3 в зоне d - при пересоздании ВМ
  возможны проблемы создания в d; запасной вариант - перенести в a
- Эксперт про проверку: постоянно живые стенды при проверке НЕ
  критичны, достаточно скриншотов и README - но решает свой
  дипломный руководитель. Уточнить у своего до решения об
  уничтожении инфры после защиты
- SA/бакет созданные вне TF (кли) - допустимо ("проблема курицы и
  яйца" - эксперт разрешил создавать через cli) - подтверждает наше
  решение раздела 3
- Секреты для CI - через переменные окружения / Secrets CI-системы
  (TF_VAR_<имя>) - подтверждает нашу схему GitHub Secrets


## 14. Временный раздел для сохранения текущей сырой информации