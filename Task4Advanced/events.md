# Каталог доменных событий

Доменное событие — неизменяемый факт, который уже произошёл. Названия используются в прошедшем времени. Доставка выполняется как минимум один раз, поэтому потребители обязаны быть идемпотентными.

## Общий envelope

Каждое событие содержит:

```json
{
  "event_id": "uuid",
  "event_type": "string",
  "event_version": 1,
  "occurred_at": "2026-08-16T12:00:00Z",
  "producer": "bounded-context-name",
  "aggregate_type": "string",
  "aggregate_id": "string",
  "correlation_id": "uuid",
  "causation_id": "uuid",
  "region_id": "string",
  "data_classification": "public|internal|confidential|restricted",
  "payload": {}
}
```

## События

| Событие | Техническое имя | Контекст-источник | Основные подписчики | Семантика и минимальный payload |
|---|---|---|---|---|
| Зарегистрирован новый пациент | `patient.registered.v1` | Patient Registry | Clinical Operations, Payments & Accounts, Analytics | Создан профиль: `patient_id`, `registered_at`, `clinic_id`, `region_id`; без ФИО в аналитическом topic |
| Согласие пациента изменено | `patient.consent-changed.v1` | Patient Registry | Clinical Operations, AI Diagnostics | Изменилась применимость согласия: `patient_id`, `consent_type`, `status`, `effective_at` |
| Приём запланирован | `appointment.scheduled.v1` | Clinical Operations | Patient Registry, Analytics | Создана запись: `appointment_id`, `patient_id`, `clinic_id`, `specialty_code`, `starts_at` |
| Пациент принят в клинике | `appointment.checked-in.v1` | Clinical Operations | Analytics | Факт прихода: `appointment_id`, `clinic_id`, `checked_in_at`; используется для пациентского потока |
| Эпизод лечения завершён | `care-episode.completed.v1` | Clinical Operations | Payments & Accounts, Analytics | Услуга завершена: `care_episode_id`, `patient_id`, `service_codes`, `completed_at`; без медицинских записей |
| Рецепт выписан | `prescription.issued.v1` | Clinical Operations | Pharmacy Fulfillment | Разрешён заказ: `prescription_id`, `patient_id`, `medicine_codes`, `valid_until` |
| Диагностическое исследование завершено | `diagnostic-study.completed.v1` | Diagnostic Studies | Clinical Operations, AI Diagnostics | Исследование готово: `study_id`, `patient_id`, `study_type`, `result_ref`; restricted topic, без файла результата |
| ИИ-исследование запрошено | `ai-study.requested.v1` | Clinical Operations | AI Diagnostics | Нужно запустить модель: `ai_study_id`, `study_id`, `model_purpose`, `input_ref`; restricted topic |
| Пройдено исследование ИИ | `ai-study.completed.v1` | AI Diagnostics | Clinical Operations, Analytics | Обработка завершена: `ai_study_id`, `study_id`, `model_version`, `status`, `completed_at`; аналитика получает только факт и статус |
| Счёт за медицинскую услугу выставлен | `invoice.issued.v1` | Payments & Accounts | Clinical Operations, Analytics | Создано начисление: `invoice_id`, `care_episode_id`, `amount`, `currency`, `due_at` |
| Платёж завершён | `payment.completed.v1` | Payments & Accounts | Clinical Operations, Lending, Analytics | Деньги проведены: `payment_id`, `purpose_type`, `purpose_id`, `amount`, `currency`, `completed_at` |
| Платёж отклонён | `payment.rejected.v1` | Payments & Accounts | Clinical Operations, Lending | Платёж не проведён: `payment_id`, `purpose_id`, `reason_code`, `rejected_at` |
| Создан кредитный договор | `loan-agreement.created.v1` | Lending | Payments & Accounts, Analytics | Договор активирован: `loan_agreement_id`, `customer_id`, `principal`, `currency`, `started_at` |
| Возникла просрочка по кредиту | `loan-payment.overdue.v1` | Lending | Payments & Accounts, Analytics | Платёж просрочен: `loan_agreement_id`, `installment_id`, `overdue_amount`, `overdue_since` |
| Заказ лекарства создан | `medication-order.created.v1` | Pharmacy Fulfillment | Clinical Operations, Analytics | Рецепт принят: `medication_order_id`, `prescription_id`, `status`, `created_at` |
| Лекарства зарезервированы | `medication.reserved.v1` | Pharmacy Fulfillment | Clinical Operations | Резерв подтверждён: `medication_order_id`, `reservation_id`, `pickup_location_id`, `expires_at` |
| Медицинское устройство зарегистрировано | `medical-device.registered.v1` | Device Management | Clinical Operations, Analytics | Устройство доступно: `device_id`, `model_code`, `clinic_id`, `registered_at` |
| Пакет измерений принят | `measurement-batch.received.v1` | Device Management | Clinical Operations, AI Diagnostics | Получена телеметрия: `measurement_batch_id`, `device_id`, `period`, `data_ref`; restricted topic |
| Обнаружена неисправность устройства | `medical-device.fault-detected.v1` | Device Management | Clinical Operations, Analytics | Требуется обслуживание: `device_id`, `fault_code`, `severity`, `detected_at` |
| Data product опубликован | `data-product.published.v1` | Analytics & Reporting | Portal, Data Catalog | Набор доступен: `data_product_id`, `schema_version`, `owner`, `classification`, `published_at` |

## Правила публикации

- Порядок гарантируется в пределах одного `aggregate_id`, но не между разными агрегатами.
- Схемы хранятся в Schema Registry и меняются с проверкой обратной совместимости.
- Producer записывает изменение агрегата и событие атомарно через Transactional Outbox.
- Ошибки обработки попадают в DLQ, после исправления возможен контролируемый replay.
- Медицинские изображения и тексты заключений не передаются через аналитические topics. Для операционного обмена используется защищённая ссылка с коротким сроком жизни и отдельной авторизацией.
