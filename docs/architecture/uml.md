---
title: UML-модель SiteTrade MVP
version: 0.1.0
status: in-review
updated: 2026-08-16
owners:
  - system-analyst
  - platform-architect
reviewers:
  - backend-developer
  - qa-engineer
  - furniture-engineer
---

# UML-модель SiteTrade MVP

## 1. Доменная модель

```mermaid
classDiagram
    class AdminUser {
      +UUID id
      +string email
      +string passwordHash
      +AdminStatus status
      +datetime lastLoginAt
    }

    class Category {
      +UUID id
      +string name
      +string slug
      +int sortOrder
      +bool published
    }

    class Product {
      +UUID id
      +string name
      +string slug
      +string description
      +ProductStatus status
      +int loadKg
      +datetime publishedAt
    }

    class ProductVariant {
      +UUID id
      +string sku
      +int widthMm
      +int lengthMm
      +int heightMm
      +string material
      +string color
      +string leadTimeNote
    }

    class PriceVersion {
      +UUID id
      +int amountKopecks
      +string currency
      +datetime validFrom
      +datetime validTo
      +UUID changedBy
    }

    class ProductImage {
      +UUID id
      +string objectKey
      +string altText
      +int sortOrder
      +bool primary
    }

    class OrderLead {
      +UUID id
      +string number
      +string customerName
      +string phone
      +string email
      +SupportedCity city
      +LeadStatus status
      +string comment
      +datetime consentAt
      +datetime createdAt
    }

    class ContactAttempt {
      +UUID id
      +datetime attemptedAt
      +string outcome
      +string note
      +UUID adminId
    }

    class Review {
      +UUID id
      +int rating
      +string text
      +string authorDisplayName
      +ReviewStatus status
      +datetime reviewDate
    }

    class ReviewSource {
      +UUID id
      +string name
      +string sourceUrl
      +string externalId
      +CollectionDecision decision
    }

    class AuditEvent {
      +UUID id
      +UUID actorId
      +string action
      +string entityType
      +UUID entityId
      +json before
      +json after
      +datetime occurredAt
    }

    Category "1" --> "0..*" Product : contains
    Product "1" --> "1..*" ProductVariant : offers
    ProductVariant "1" --> "1..*" PriceVersion : priced by
    Product "1" --> "1..*" ProductImage : illustrated by
    Product "0..1" --> "0..*" OrderLead : requested for
    OrderLead "1" --> "0..*" ContactAttempt : contacted through
    Product "0..1" --> "0..*" Review : receives
    Review "0..*" --> "1" ReviewSource : attributed to
    AdminUser "1" --> "0..*" PriceVersion : changes
    AdminUser "1" --> "0..*" ContactAttempt : performs
    AdminUser "1" --> "0..*" AuditEvent : creates
```

## 2. Состояния заказ-заявки

```mermaid
stateDiagram-v2
    [*] --> New: форма принята
    New --> Contacting: оператор начал обработку
    Contacting --> Contacting: повторная попытка связи
    Contacting --> Confirmed: условия согласованы
    Contacting --> Cancelled: отказ или связь не установлена
    Confirmed --> Completed: заказ исполнен
    Confirmed --> Cancelled: заказ отменен
    Completed --> [*]
    Cancelled --> [*]
```

Правила:

- переход выполняет только аутентифицированный администратор/оператор;
- причина отмены обязательна;
- каждый переход создает событие аудита;
- покупатель не изменяет статус и не входит в систему.

## 3. Отправка заказ-заявки

```mermaid
sequenceDiagram
    actor Buyer as Покупатель
    participant Web as Next.js
    participant API as NestJS API
    participant DB as PostgreSQL
    participant Admin as Администратор

    Buyer->>Web: Заполняет форму
    Web->>API: POST /api/v1/leads
    API->>API: Проверяет поля, город, согласие и idempotency key
    API->>DB: Создает заявку со статусом new
    DB-->>API: Номер заявки
    API->>DB: Добавляет audit event lead.created
    API-->>Web: 201 Created и номер заявки
    Web-->>Buyer: Показывает подтверждение и ожидание звонка
    Admin->>API: Запрашивает новые заявки
    API->>DB: Читает очередь заявок
    API-->>Admin: Возвращает заявки
```

## 4. Ручное изменение цены

```mermaid
sequenceDiagram
    actor Admin as Администратор
    participant UI as Admin UI
    participant API as NestJS API
    participant DB as PostgreSQL

    Admin->>UI: Вводит новую цену и дату действия
    UI->>API: POST /api/v1/admin/variants/{id}/prices
    API->>API: Проверяет сессию, права и сумму
    API->>DB: Начинает транзакцию
    API->>DB: Закрывает предыдущую PriceVersion
    API->>DB: Создает новую PriceVersion
    API->>DB: Создает audit event price.changed
    API->>DB: Фиксирует транзакцию
    API-->>UI: Новая текущая цена
```

## 5. Публикация товара

```mermaid
sequenceDiagram
    actor Admin as Администратор
    participant UI as Admin UI
    participant API as NestJS API
    participant DB as PostgreSQL
    participant Storage as Object Storage

    Admin->>UI: Заполняет товар и загружает изображения
    UI->>Storage: Загружает файл по подписанному URL
    UI->>API: Сохраняет metadata изображения
    Admin->>UI: Нажимает Опубликовать
    UI->>API: POST /api/v1/admin/products/{id}/publish
    API->>DB: Проверяет обязательные поля, варианты и цену
    alt данные полны
        API->>DB: Меняет статус на published и пишет аудит
        API-->>UI: Товар опубликован
    else данные неполны
        API-->>UI: 422 и список отсутствующих полей
    end
```

## 6. Границы модели

- покупатель не представлен учетной записью;
- заказ-заявка не является подтверждением цены, срока или сборки;
- оплата и чек находятся вне MVP;
- автоматический импорт отзывов относится к P1;
- технические классы framework-уровня появятся только после реализации.
