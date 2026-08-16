# Универсальный Terraform-модуль виртуальной машины

Модуль `modules/vm` создаёт в Yandex Cloud:

- виртуальную машину с заданным количеством ядер и объёмом RAM;
- загрузочный диск из указанного образа;
- отдельный подключаемый диск с данными;
- сетевой интерфейс в существующей подсети;
- SSH-доступ по переданному публичному ключу.

В модуле нет настроек, привязанных к конкретному окружению. Конфигурации `dev`, `stage` и `prod` находятся в отдельных каталогах и передают значения через свои `.tfvars`.

## Структура

```text
Task1Advanced/
├── modules/
│   └── vm/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── envs/
    ├── dev/
    │   ├── main.tf
    │   ├── variables.tf
    │   ├── outputs.tf
    │   └── dev.tfvars
    ├── stage/
    │   └── ...
    └── prod/
        └── ...
```

## Входные параметры модуля

| Параметр | Тип | Обязательный | Описание |
|---|---|---:|---|
| `vm_name` | `string` | да | Имя ВМ |
| `hostname` | `string` | да | Имя хоста |
| `zone` | `string` | да | Зона доступности |
| `cores` | `number` | да | Количество ядер |
| `memory` | `number` | да | Объём RAM в ГБ |
| `boot_disk` | `object` | да | Образ, тип и размер загрузочного диска |
| `attached_disk` | `object` | да | Тип, размер, имя устройства и признак автоудаления подключаемого диска |
| `subnet_id` | `string` | да | ID существующей подсети |
| `ssh_public_key` | `string` | да | Публичный SSH-ключ |
| `description` | `string` | нет | Описание ВМ |
| `platform_id` | `string` | нет | Аппаратная платформа |
| `core_fraction` | `number` | нет | Гарантированная доля CPU |
| `enable_nat` | `bool` | нет | Нужен ли публичный IP |
| `ssh_user` | `string` | нет | Пользователь для SSH |
| `preemptible` | `bool` | нет | Использовать ли прерываемую ВМ |
| `allow_stopping_for_update` | `bool` | нет | Разрешить остановку ВМ при обновлении |

## Выходные параметры

Модуль возвращает:

- `vm_id` — ID виртуальной машины;
- `vm_name` — имя виртуальной машины;
- `hostname` — имя хоста;
- `internal_ip_address` — внутренний IP-адрес;
- `external_ip_address` — публичный IP-адрес или `null`, если NAT отключён;
- `attached_disk_id` — ID подключаемого диска.

## Подготовка к запуску

1. Установить Terraform версии 1.5 или новее.
2. Установить и настроить Yandex Cloud CLI.
3. Выполнить аутентификацию. Токен можно передать через переменную окружения `YC_TOKEN`.
4. В нужном `.tfvars` заменить значения `replace-with-...` на реальные ID облака, каталога, образа, подсети и публичный SSH-ключ.

Секреты и приватный SSH-ключ в репозиторий добавлять не нужно.

## Запуск окружений

Для `dev`:

```bash
cd Task1Advanced/envs/dev
terraform init
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

Для `stage`:

```bash
cd Task1Advanced/envs/stage
terraform init
terraform plan -var-file=stage.tfvars
terraform apply -var-file=stage.tfvars
```

Для `prod`:

```bash
cd Task1Advanced/envs/prod
terraform init
terraform plan -var-file=prod.tfvars
terraform apply -var-file=prod.tfvars
```

Для каждого окружения Terraform создаёт отдельный state в его каталоге. В командной работе state следует хранить в отдельном удалённом backend для каждого окружения.
