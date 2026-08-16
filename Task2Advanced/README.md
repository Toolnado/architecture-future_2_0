# Terraform CI/CD с удалённым состоянием

В этом задании инфраструктура Yandex Cloud разворачивается через GitHub Actions. Terraform state хранится в Yandex Object Storage, которое предоставляет S3-совместимый API.

Pipeline находится в `.github/workflows/terraform.yml` и запускается вручную через вкладку **Actions**. При запуске выбираются окружение (`dev`, `stage`, `prod`) и команда (`plan` или `apply`).

## Структура

```text
Task2Advanced/
├── backend.tf
├── versions.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── envs/
│   ├── dev.tfvars
│   ├── stage.tfvars
│   └── prod.tfvars
└── README.md

.github/workflows/terraform.yml
```

## Удалённое состояние

В `backend.tf` настроен S3 backend с endpoint Yandex Object Storage. Имя bucket и ключ state передаются во время `terraform init`, поэтому в репозитории нет данных конкретного аккаунта.

Для окружений используются отдельные объекты:

```text
future20/dev/task2.tfstate
future20/stage/task2.tfstate
future20/prod/task2.tfstate
```

Параметр `use_lockfile = true` включает блокировку state. GitHub Actions дополнительно использует отдельную concurrency group для каждого окружения, поэтому два запуска для одного окружения не меняют инфраструктуру одновременно.

Для bucket нужно:

- включить versioning для восстановления предыдущей версии state;
- запретить публичный доступ;
- включить серверное шифрование ключом Yandex KMS;
- выдать сервисному аккаунту `ListBucket`, `GetObject` и `PutObject` только на нужный state;
- дополнительно разрешить `GetObject`, `PutObject` и `DeleteObject` для файла `<state>.tflock`.

Bucket создаётся заранее, отдельно от этой конфигурации: Terraform не может создать хранилище, в котором должен находиться его state, в рамках того же backend.

## Переменные GitHub

В репозитории нужно создать GitHub Environments с именами `dev`, `stage` и `prod`. В каждом Environment задаются свои значения.

Обычные переменные (**Variables**):

| Имя | Назначение |
|---|---|
| `TF_STATE_BUCKET` | Имя bucket для Terraform state |
| `YC_CLOUD_ID` | ID облака Yandex Cloud |
| `YC_FOLDER_ID` | ID отдельного каталога окружения |
| `YC_SUBNET_ID` | ID подсети окружения |
| `YC_BOOT_IMAGE_ID` | ID образа загрузочного диска |

Секреты (**Secrets**):

| Имя | Назначение |
|---|---|
| `TF_STATE_ACCESS_KEY` | Статический access key сервисного аккаунта для Object Storage |
| `TF_STATE_SECRET_KEY` | Secret key сервисного аккаунта для Object Storage |
| `YC_TOKEN` | Токен сервисного аккаунта для управления инфраструктурой |
| `VM_SSH_PUBLIC_KEY` | Публичный SSH-ключ для создаваемой ВМ |

Секреты не передаются аргументами командной строки и не записываются в `.tfvars`. GitHub Actions передаёт их процессам через переменные окружения и маскирует в логах.

## Логика pipeline

Pipeline выполняет шаги:

1. Загружает репозиторий.
2. Устанавливает Terraform 1.15.8.
3. Проверяет форматирование командой `terraform fmt -check`.
4. Выполняет `terraform init` и подключает удалённый backend выбранного окружения.
5. Проверяет конфигурацию командой `terraform validate`.
6. Создаёт plan с нужным `.tfvars` и сохраняет его только на временном runner.
7. Если выбрана команда `apply`, применяет именно сохранённый plan.

Plan не публикуется как общедоступный artifact, потому что бинарный plan может содержать чувствительные значения. После завершения job временный runner и файл `tfplan` удаляются.

## Ручное подтверждение apply

Сам `apply` возможен только при ручном запуске workflow с параметром `command = apply`. Для `prod` в настройках GitHub Environment нужно включить правило **Required reviewers**. Тогда job остановится перед получением production-секретов и продолжится только после подтверждения ответственного сотрудника.

## Локальная проверка

Для локального запуска нужны те же переменные окружения и доступ к S3 bucket:

```bash
cd Task2Advanced

export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
export YC_TOKEN="..."
export TF_VAR_cloud_id="..."
export TF_VAR_folder_id="..."
export TF_VAR_subnet_id="..."
export TF_VAR_boot_image_id="..."
export TF_VAR_ssh_public_key="..."

terraform init \
  -backend-config="bucket=your-terraform-state-bucket" \
  -backend-config="key=future20/dev/task2.tfstate"

terraform plan -var-file=envs/dev.tfvars
```

Локальные `*.tfstate`, `.terraform/` и файлы plan исключены через `.gitignore`. Рабочее состояние хранится только в удалённом backend.
