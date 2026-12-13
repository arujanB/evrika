# evrika_shop

Flutter-приложение магазина техники: каталог, корзина, оплата картой / QR / при получении, отслеживание заказа, offline-first.

## Сдача

| Что | Ссылка |
|---|---|
| Release APK | [app-release.apk (v1.0.0)](https://github.com/arujanB/evrika/releases/download/v1.0.0/app-release.apk) |
| Видео-демо | [Google Drive](https://drive.google.com/file/d/1Z5246N3sjKJ6KB9M2EKQ2R1bqFnex_Ro/view?usp=sharing) |
| AI-log (работа с агентом) | [`docs/ai-log.md`](docs/ai-log.md) |
| Правила для агента | [`CLAUDE.md`](CLAUDE.md) |

## Запуск

**Flutter 3.50.0** (Dart из его комплекта), зафиксирован через [FVM](https://fvm.app) в файле `.fvmrc` (лежит в git). Все команды — только через `fvm`.

```bash
# 1. Установить нужную версию Flutter (один раз)
fvm install            # прочитает 3.50.0 из .fvmrc

# 2. Зависимости
fvm flutter pub get

# 3. Кодогенерация: freezed, json_serializable, retrofit, injectable, адаптеры hive_ce
fvm dart run build_runner build --delete-conflicting-outputs

# 4. Локализация (ARB → AppLocalizations)
fvm flutter gen-l10n

# 5. Заполнить mockapi справочными данными (категории, товары, баннеры, магазины, конфиг).
#    Нужно один раз на чистый проект mockapi; если данные уже есть — скрипт ничего не тронет.
fvm dart run tool/seed_content.dart          # --reset — перезалить (подробнее в «Заполнение content»)

# 6. Запуск
fvm flutter run

# Проверки и сборка
fvm flutter analyze                          # 0 issues
fvm flutter test
fvm flutter build apk --release              # → build/app/outputs/flutter-apk/app-release.apk
```

## Тестовые данные

| Что | Значение |
|---|---|
| Вход (email) | `emily.johnson@x.dummyjson.com` / `emilyspass` |
| Вход (телефон) | `+81 965-431-3024` / `emilyspass` |
| Карта — успешная оплата | `4242 4242 4242 4242`, любой будущий срок (`12/30`), любой CVV (`123`) |
| Карта — банк отклоняет | `4000 0000 0000 0002`, любой будущий срок, любой CVV |
| QR-оплата | ничего вводить не нужно: «банк» сам подтвердит оплату через `qrAutoPayDelaySec` (см. «Оплата») |

Регистрация — имитация DummyJSON: после неё приложение входит под тем же демо-аккаунтом (см. «Авторизация»).

## Архитектура

Clean Architecture с разбивкой по фичам. Зависимости направлены только внутрь: `presentation → domain ← data`.

```
lib/
├── main.dart                 точка входа: DI, hive, запуск App
├── app/                      MaterialApp.router, тема, локаль
├── core/                     общая инфраструктура, без бизнес-логики фич
│   ├── di/                   get_it + injectable
│   ├── network/              Dio, интерсепторы (токен, лог), проверка сети
│   ├── storage/              hive_ce, flutter_secure_storage
│   ├── router/               go_router: StatefulShellRoute + auth redirect
│   ├── theme/                ThemeData + ThemeExtension (светлая/тёмная)
│   ├── l10n/                 app_ru.arb, app_kk.arb → generated/
│   ├── error/                Failure, исключения, Result
│   └── utils/                цены/даты, маска карты, алгоритм Луна
├── ui_kit/                   общие виджеты: ProductCard, PrimaryButton, QuantityStepper,
│                             Loading/Error/Empty/OfflineBanner, CountBadge, PageIndicator
└── features/                 auth, home, catalog, product, cart,
    └── <feature>/            checkout, orders, notifications, settings
        ├── presentation/     Cubit + State (freezed), pages, widgets
        │        │  вызывает только use cases
        │        ▼
        ├── domain/           чистый Dart: entities (freezed, без JSON),
        │        ▲            абстрактные репозитории, use cases
        │        │  реализует интерфейсы domain
        └── data/             DTO (freezed + json), mappers DTO → entity,
                              datasources: remote (retrofit) / local (hive),
                              репозитории: кэш → сеть → кэш (offline-first)
```

Поток данных на примере списка товаров категории:

```
CategoryProductsPage ──► CategoryProductsCubit ──► GetCachedProducts / FetchProductsPage (use cases)
                                                              │
                                                  ProductRepository (интерфейс, domain)
                                                              │
                                                  ProductRepositoryImpl (data)
                                                   ├─ ProductsLocalDataSource      (hive: сразу отдать кэш)
                                                   └─ DummyJsonProductsDataSource  (retrofit: обновить кэш и UI)
                                                              │
                                                  DTO ──mapper──► entity ──► Result (entity или Failure)
```

Правила слоёв:
- `domain` не импортирует Flutter, dio и hive.
- Маппинг DTO → entity — только в `data`; в UI попадают только entities.
- Репозиторий не бросает исключения наружу: возвращает `Result` (успех или `Failure`).
- Cubit вызывает только use cases; виджеты не содержат бизнес-логики.

## Почему Bloc (Cubit), а не Riverpod

- **Явная граница слоёв.** Cubit — обычный класс, который получает use cases через конструктор (из `get_it`). В Riverpod провайдеры сами становятся и DI, и состоянием, и границы между data/domain/presentation легко размываются.
- **Одно место для логики экрана.** Состояние описано freezed-классом, а переходы — методами Cubit (`load`, `refresh`, `pay`…). Их видно целиком, без цепочек зависимых провайдеров.
- **Простые тесты.** Cubit создаётся в тесте как обычный объект с моками use cases (`mocktail`) и проверяется по последовательности состояний, без `ProviderContainer` и переопределений.
- **Cubit, а не Bloc с событиями.** Экранам магазина не нужны трансформации потока событий (`debounce`, `switchMap`), а вызов метода читается проще, чем отдельный класс на каждое событие.
- **Зрелость и предсказуемость.** `flutter_bloc` стабилен, не требует кодогенерации для самого состояния и хорошо известен ревьюерам; Riverpod за последние версии заметно менял API (generator, Notifier).

## Пакеты

Все зависимости из `pubspec.yaml`, по одной строке обоснования.

| Пакет | Зачем |
|---|---|
| `flutter_localizations` (SDK) | Делегаты локализации Material/Widgets для ru и kk. |
| `material_ui` | Во Flutter 3.50 `package:flutter/material.dart` устарел; Material-виджеты берём из отдельного пакета. |
| `cupertino_ui` | В Flutter 3.50 `GlobalCupertinoLocalizations` переехал из `flutter_localizations` сюда. |
| `cupertino_icons` | Шрифт иконок iOS-стиля (стандартная зависимость шаблона Flutter). |
| `flutter_bloc` | Управление состоянием через Cubit (обоснование выше). |
| `go_router` | Декларативный роутинг: `StatefulShellRoute` для вкладок, `redirect` для защищённых маршрутов, deep links. |
| `dio` | HTTP-клиент с интерсепторами (токен + refresh, логирование) и таймаутами. |
| `retrofit` | Типобезопасные API-клиенты поверх dio по аннотациям, без ручного разбора URL. |
| `connectivity_plus` **7.0.0** (зафиксирована) | Стрим событий подключения от ОС для offline-first; наличие интернета перепроверяется `GET dummyjson.com/test`. С 7.1.0 требует SDK iOS 26 (Xcode 26+) и не собирается в Xcode 16.x — не поднимать без перехода на Xcode 26. |
| `freezed_annotation` | Аннотации для неизменяемых моделей, State и sealed-классов с `copyWith`/`==`. |
| `json_annotation` | Аннотации для генерации `fromJson`/`toJson` у DTO. |
| `hive_ce` | Быстрый локальный кэш (key-value) для offline-first и офлайн-корзины; поддерживаемый форк Hive. |
| `hive_ce_flutter` | `Hive.initFlutter()`: инициализирует hive_ce в папке приложения на устройстве. |
| `flutter_secure_storage` | Токены доступа в Keychain / Keystore, а не в открытом кэше. |
| `get_it` | Service locator — контейнер зависимостей. |
| `injectable` | Регистрация зависимостей в `get_it` аннотациями и кодогенерацией, без ручной простыни. |
| `cached_network_image` | Загрузка картинок с дисковым кэшем — картинки видны и офлайн. |
| `qr_flutter` | Отрисовка QR-кода для оплаты по QR. |
| `intl` | Форматирование цен (₸) и дат по локали; основа `flutter gen-l10n`. |
| `flutter_test` (dev, SDK) | Unit- и widget-тесты. |
| `flutter_lints` (dev) | Официальный набор правил линтера; цель — `flutter analyze` без замечаний. |
| `build_runner` (dev) | Запускает все генераторы кода. |
| `freezed` (dev) | Генератор кода для `freezed_annotation`. |
| `json_serializable` (dev) | Генератор `fromJson`/`toJson` для DTO. |
| `retrofit_generator` (dev) | Генератор реализаций retrofit-клиентов. |
| `injectable_generator` (dev) | Генератор конфигурации DI для `injectable`. |
| `hive_ce_generator` (dev) | Генерирует адаптеры hive_ce, чтобы не писать сериализацию для кэша руками. |
| `mocktail` (dev) | Моки зависимостей в unit-тестах без кодогенерации (в отличие от mockito). |

## Тесты

`test/` повторяет структуру `lib/`: unit-тесты use cases, репозиториев (моки через `mocktail`, HTTP — через фейковый адаптер dio), cubit-ов; widget-тесты `ui_kit` и экранов, в том числе корзины: свайп → диалог → «Отмена» возвращает товар, «Удалить» удаляет.

## Локализация

ARB-файлы лежат в `lib/core/l10n/` (`app_ru.arb` — шаблон, `app_kk.arb`), код генерируется в `lib/core/l10n/generated/` (настройки в `l10n.yaml`).

## Источники данных

Используются только бесплатные мок-сервисы.

| Данные | Сервис |
|---|---|
| Авторизация (login / me / refresh) | DummyJSON |
| Смартфоны, ноутбуки, аксессуары | DummyJSON (`smartphones`, `laptops`, `mobile-accessories`) |
| ТВ, бытовая техника, аудио; категории, баннеры, магазины, РЦ, конфиг, уведомления | mockapi.io, ресурс `/content` |
| Заказы, отправления, оплата | mockapi.io, ресурс `/orders` |

Почему так:
- **DummyJSON** даёт настоящий JWT с refresh и сотни товаров с фото, поиском и пагинацией. Но в нём нет телевизоров, бытовой техники и аудио, и в него нельзя писать.
- **mockapi.io** — единственный из разрешённых сервисов, где POST/PUT действительно сохраняются. На бесплатном плане 1 проект и **2 ресурса**, поэтому всё, кроме заказов, лежит в одном ресурсе `content` с полем `type`.
- **my-json-server** не используется: на момент проектирования отвечал 530, и у него лимит ответа около 10 КБ.
- **Beeceptor** не используется: 50 запросов в день и 3 правила, опрос статуса оплаты исчерпает лимит за пару минут.

Картинки для своих товаров и баннеров берутся из генератора DummyJSON: `https://dummyjson.com/image/600x600/111827/ffffff?text=LG+OLED55C4`.

### DummyJSON — `https://dummyjson.com`

| Метод | Путь | Назначение |
|---|---|---|
| POST | `/auth/login` `{username, password, expiresInMins}` | вход → `accessToken`, `refreshToken`, `id`, … |
| GET | `/auth/me` (Bearer) | профиль |
| POST | `/auth/refresh` `{refreshToken, expiresInMins}` | обновление токенов при 401 |
| GET | `/users/filter?key=email\|phone&value=…&select=id,username` | найти username по email или телефону перед входом |
| POST | `/users/add` `{firstName, lastName, email\|phone, password}` | регистрация (только имитация, см. ниже) |
| GET | `/products/category/{slug}?limit=20&skip=0` | товары категории |
| GET | `/products/{id}` | карточка товара |
| GET | `/products/search?q=` | поиск |

Тестовый пользователь: `emilys` / `emilyspass` (id 1), email `emily.johnson@x.dummyjson.com`, телефон `+81 965-431-3024`.

#### Авторизация

- **Вход по email или телефону.** DummyJSON входит только по `username`, поэтому сначала `GET /users/filter` находит пользователя, а затем `POST /auth/login` выполняет вход с его username.
  - Фильтр ищет **точное** совпадение: регистр важен, по подстроке не находит. Поэтому ввод нормализуется (`CredentialsValidator`):
    - email: без пробелов по краям и в нижнем регистре;
    - телефон: только международный формат (`+`, код страны, 10 цифр), приводится к виду DummyJSON: `+7 (701) 123 45 67` → `+7 701-123-4567`.
  - У всех 208 пользователей DummyJSON номер записан как `+КОД XXX-XXX-XXXX`, номеров `+7` нет.
  - Пользователь не найден и неверный пароль дают одну ошибку: так не раскрываем, есть ли аккаунт.
- **Регистрация — имитация.** `POST /users/add` отвечает `id: 209`, но пользователя не сохраняет, войти под ним нельзя. Поэтому после успешного `/users/add` приложение входит под демо-аккаунтом `emilys` и сообщает об этом в SnackBar. Токены при этом настоящие, `/auth/me` и refresh работают.
- **Автовход** (stale-while-revalidate): токены лежат в `flutter_secure_storage`, профиль — в hive-коробке `auth`. При запуске профиль сразу берётся из кэша (работает и без сети), затем `/auth/me` проверяет сессию. 401 → выход.
- **Выход** — в Профиле: стираются токены и кэш (эндпоинта выхода у DummyJSON нет).
- **Защищённые маршруты** (`lib/core/router/auth_guard.dart`): `/orders` и `/checkout` вместе с вложенными путями. Гостя отправляет на `/login?from=<путь>`, после входа он возвращается обратно. Всё остальное доступно без входа.
- **Сессия истекла**: если `AuthInterceptor` не смог обновить токен, приложение выходит из аккаунта и открывает вход с баннером; после входа пользователь вернётся на прежний экран.

Маппинг товаров DummyJSON в entity (слой data):
- цена в USD × 500 → ₸, с округлением до 10;
- `oldPrice = price / (1 − discountPercentage / 100)`, если скидка больше 0;
- характеристики собираются из `brand`, `sku`, `weight`, `dimensions`, `warrantyInformation`;
- `dcId` назначается по категории: смартфоны и аксессуары → `dc-almaty`, ноутбуки → `dc-astana`.

ID товаров DummyJSON лежат в диапазоне 1–194, свои товары начинаются с 10000. По ID репозиторий понимает, в какой источник идти.

### mockapi.io — `https://6b1d774b7373e3cd83ed2804.mockapi.io`

#### Ресурс `content`

Каждая запись выглядит так: `{ id, type, key, createdAt, data }`.

| Поле | Тип | Смысл |
|---|---|---|
| `type` | String | `config`, `category`, `banner`, `store`, `dc`, `product`, `notification` |
| `key` | String | ключ фильтра: у `product` это `categoryId`, у `notification` это `userId`, у `category` и `dc` это их id |
| `createdAt` | Date | для сортировки уведомлений |
| `data` | Object | полезные данные, формат зависит от `type` |

| Метод | Путь | Назначение |
|---|---|---|
| GET | `/content?type=config` | конфиг (первая запись) |
| GET | `/content?type=category` / `banner` / `store` / `dc` | справочники |
| GET | `/content?type=product&key=tv&page=1&limit=20` | свои товары категории |
| GET | `/content?type=product` | все свои товары (поиск по `title` и карточка по `productId` на клиенте) |
| GET | `/content?type=notification&key={userId}&sortBy=createdAt&order=desc` | уведомления |
| PUT | `/content/{id}` | отметить уведомление прочитанным (отправляется **весь** `data` с `isRead: true`) |
| POST | `/content` | новое уведомление |

Примеры `data`:
```json
{ "type": "config", "data": { "cashOnDeliveryEnabled": true, "qrPollIntervalSec": 3, "qrTimeoutSec": 120, "qrAutoPayDelaySec": 10 } }
{ "type": "category", "key": "tv", "data": { "id": "tv", "source": "evrika", "order": 3 } }
{ "type": "category", "key": "smartphones", "data": { "id": "smartphones", "source": "dummyjson", "slug": "smartphones", "order": 1 } }
{ "type": "banner", "data": { "imageUrl": "https://dummyjson.com/image/800x400/…", "link": "/catalog/tv", "order": 1 } }
{ "type": "store", "data": { "storeId": 1, "city": "Алматы", "address": "пр. Абая, 44", "lat": 43.2389, "lng": 76.9286, "workHours": "10:00–21:00", "phone": "+77272000001" } }
{ "type": "dc", "key": "dc-astana", "data": { "id": "dc-astana", "city": "Астана" } }
{ "type": "product", "key": "tv", "data": {
    "productId": 10001, "brand": "LG", "title": "LG OLED55C4", "description": "…",
    "price": 649990, "oldPrice": 799990, "stock": 7, "dcId": "dc-astana",
    "images": ["https://dummyjson.com/image/…", "…"],
    "specs": [{ "key": "diagonal", "value": "55\"" }, { "key": "resolution", "value": "3840×2160" }] } }
{ "type": "notification", "key": "1", "createdAt": "2026-12-12T09:00:00Z",
  "data": { "kind": "promo", "link": "/catalog/tv", "orderId": null, "shipmentId": null, "status": null, "isRead": false } }
```
- Названия категорий, подписи характеристик (по `key`) и тексты уведомлений (по `kind`) берутся из ARB, на ru и kk.
- `kind` уведомления: `order_created | payment_succeeded | payment_failed | shipment_status | promo`.

#### Ресурс `orders`

| Метод | Путь | Назначение |
|---|---|---|
| POST | `/orders` | создать заказ |
| GET | `/orders?userId={id}&sortBy=createdAt&order=desc` | мои заказы |
| GET | `/orders/{id}` | детали, отслеживание, опрос статуса оплаты |
| PUT | `/orders/{id}` | смена `paymentStatus` / статусов, движение отправлений (`shipments` целиком) |

```json
{
  "id": "1", "userId": 1, "createdAt": "2026-12-12T10:00:00Z",
  "status": "awaiting_payment",
  "paymentMethod": "qr", "paymentStatus": "pending",
  "deliveryType": "pickup", "storeId": 1, "storeAddress": "Алматы, пр. Абая, 44", "address": null,
  "total": 699980,
  "shipments": [
    {
      "id": "1", "dcId": "dc-astana", "status": "handed_to_courier",
      "items": [{ "productId": 10001, "title": "LG OLED55C4", "price": 649990, "qty": 1, "imageUrl": "https://…" }],
      "history": [
        { "status": "accepted", "at": "2026-12-12T10:00:00Z", "data": { "orderedAt": "2026-12-12T10:00:00Z" } },
        { "status": "processed", "at": "2026-12-12T10:01:00Z", "data": {} },
        { "status": "assembled", "at": "2026-12-12T10:01:30Z", "data": {} },
        { "status": "handed_to_courier", "at": "2026-12-12T10:02:00Z", "data": { "courierService": "Dala Courier" } }
      ]
    }
  ]
}
```
Возможные значения полей:
- `paymentMethod`: `card | qr | cash`
- `paymentStatus`: `pending | paid | failed | expired`
- `status`: `awaiting_payment | processing | completed | cancelled`
- `shipment.status` (ровно 8, по порядку): `accepted | processed | assembled | handed_to_courier | at_sorting_center | out_for_delivery | awaiting_customer | delivered`
- `storeAddress` — снимок «город, адрес» магазина самовывоза на момент заказа (нужен статусу «Ожидает покупателя»).

**Разбиение на отправления:** data-слой заказа (`OrderRepositoryImpl`) группирует позиции корзины по `dcId` товара. Отдельного бэкенда нет, поэтому это имитация сервера. Он же:
- назначает `id` отправления порядковым номером (`"1"`, `"2"`): `id` заказа до `POST` неизвестен. На экране номер отправления — `<orderId>-<id>`, например `12-1`;
- ставит отправлению `status: accepted` и одну запись `history` с `data.orderedAt`;
- считает `total` по текущим ценам корзины;
- ставит начальные статусы: карта и QR → `awaiting_payment` + `pending`, при получении → `processing` + `pending`.
- Строки статусов переводятся в enum маппером; незнакомая строка от сервера не роняет приложение, а даёт значение по умолчанию (для отправления — `accepted`, так открываются и заказы со старыми статусами `created`, `in_transit`).

#### Особенности mockapi (проверены вручную)

- **Фильтр `?field=value` ищет подстроку:** `?userId=1` вернёт и `userId: 10`. После ответа data-слой всегда перепроверяет точное совпадение.
- **PUT обновляет только переданные поля верхнего уровня**, остальные сохраняются. Вложенный объект (`data`, `shipments`) заменяется целиком.
- **`id` записи — строка**, mockapi назначает её сам.
- **Фильтровать и сортировать можно только по полям верхнего уровня**, поэтому у `content` есть отдельные поля `key` и `createdAt`.
- **Пустая выборка по фильтру → `404 "Not found"`**, а не `[]` (например, `?type=product&key=nope`). Страница за концом списка (`page=5`) отвечает `200 []`. Data-слой считает 404 на списке пустым результатом.

### Каталог и товары

- **Категории:** `GET /content?type=category`, сортировка по `data.order`. Названия — из ARB по `id` (`categorySmartphones`, …), неизвестный `id` показывается как есть.
- **Список товаров категории** — по `source` категории, по 20 на страницу:
  - `dummyjson`: `GET /products/category/{slug}?limit=20&skip=N`, следующая страница есть, пока `skip + получено < total`. Сейчас во всех трёх категориях DummyJSON товаров меньше 20, поэтому там одна страница;
  - `evrika`: `GET /content?type=product&key={id}&page=N&limit=20` (страницы с 1), следующая есть, если пришла полная страница. Точное совпадение `type` и `key` перепроверяется.
- **Карточка:** по ID (см. выше: до 10000 — DummyJSON, иначе mockapi).
- Цены — целые тенге, на экране по локали: «649 990 ₸» (ARB `priceTenge` с `decimalPattern`).

#### Кэш (offline-first, stale-while-revalidate)

| Коробка hive | Ключ | Что лежит |
|---|---|---|
| `catalog` | `categories` | все категории |
| `products` | `list:{categoryId}` | **первая** страница списка категории |
| `products` | `item:{productId}` | просмотренные товары |

- Значение — JSON-строка `{"savedAt": "<ISO-8601>", "payload": …}` (`CacheCodec`). Время нужно для баннера «Нет сети. Обновлено 13 дек., 14:05».
- Экран сначала показывает кэш, потом запрос в сеть обновляет экран и кэш.
- Без сети остаётся кэш с баннером, дальше первой страницы список не листается. Кэша нет — экран ошибки с «Повторить».
- Сеть появилась (`WatchNetworkStatus` → `NetworkInfo.onStatusChange`) — экран обновляется сам.
- Карточку товара, которую ещё не открывали, без сети можно открыть, если товар есть в кэше какого-нибудь списка.
- Фото кэширует на диске `cached_network_image`, пока грузится — плейсхолдер.

### Корзина

Корзина живёт только на устройстве и работает полностью без сети.

| Коробка hive | Ключ | Что лежит |
|---|---|---|
| `cart` | `items` | JSON-массив позиций (без `savedAt`: это данные пользователя, а не кэш) |

```json
[{ "productId": 10001, "title": "LG OLED55C4", "price": 649990, "oldPrice": 799990,
   "stock": 7, "imageUrl": "https://…", "dcId": "dc-astana", "quantity": 1 }]
```

- **Снимок товара.** В позиции хранятся название, цены, остаток, фото и `dcId` на момент добавления, поэтому корзина открывается без сети, а `dcId` пригодится при разбиении заказа на отправления. Повторное «В корзину» / «+» на карточке обновляет снимок свежими ценой и остатком.
- **Количество** всегда от 1 до `stock`. Правило живёт в entity `Cart`, его соблюдают все use cases (`AddToCart`, `ChangeCartQuantity`, `RemoveFromCart`). Товар без остатка добавить нельзя.
- **Итоги:** «Товары» — сумма по `oldPrice` (если его нет, по `price`), «Скидка» — разница с «Итого», строка видна, только если скидка больше 0.
- **Удаление** свайпом влево, только после подтверждения в диалоге (`Dismissible` + `confirmDismiss`). На «Отмена» строка возвращается на место. Из состояния товар убирается сразу, до записи на диск: смахнутый `Dismissible` должен исчезнуть в следующем кадре. Если записать не удалось, товар вернётся, и появится SnackBar.
- **Бейдж** на вкладке «Корзина» показывает сумму штук, больше 99 — «99+». Виджет свой: `ui_kit/count_badge.dart`.
- **«Оформить заказ»:** вошедший пользователь открывает `/checkout` поверх вкладок (`push`), гость попадает на `/login?from=/checkout`.

### Оформление заказа

1. Корзина → «Оформить заказ». Гость попадает на вход (`/login?from=/checkout`), после входа возвращается.
2. `/checkout` загружает конфиг (`/content?type=config`) и магазины (`/content?type=store`). Без кэша: без сети оформлять нельзя, а условия должны быть свежими. Записи конфига нет — значения по умолчанию, наличные выключены.
3. Способ получения: **самовывоз** (магазин из списка, единственный выбирается сам) или **доставка** (адрес не короче 5 символов). В одном заказе одна точка получения.
4. Способ оплаты: карта, QR и «При получении» — последний только при `cashOnDeliveryEnabled: true`.
5. «Подтвердить заказ» → `POST /orders`. Карта → `/checkout/card/:orderId`, QR → `/checkout/qr/:orderId`. Экран оплаты **заменяет** оформление, поэтому «назад» ведёт в корзину; заказ остаётся `awaiting_payment`. При получении — сразу «Заказ оформлен».
6. После `paid` (или сразу для оплаты при получении) корзина очищается, открывается `/checkout/success/:orderId` (через `go`, назад на оплату не вернуться) с кнопкой «К заказам».

- **Без сети:** экран оформления пишет «Оформить заказ можно только при подключении к интернету. Корзина сохранена» с кнопкой «Повторить» и сам перезагружается, когда сеть появилась. Если сеть пропала при создании заказа или оплате, появится SnackBar, данные формы не теряются.
- **Двойное нажатие** «Подтвердить» / «Оплатить»: пока идёт запрос, кнопка неактивна, а cubit игнорирует повторный вызов. Тесты проверяют, что уходит ровно один запрос.

### Оплата (имитация банка)

- **Карта:** своя маска номера (`4000 0000 0000 0002`, `core/utils/card_mask.dart`), срок `MM/YY` (слэш ставится сам), CVV из 3 цифр. Проверки — `CardValidator`: номер из 16 цифр по алгоритму Луна (`core/utils/luhn.dart`); срок действует до конца указанного месяца. Затем `FakeAcquirerDataSource` («банк» с задержкой в 1 с) делает `PUT /orders/{id}`:
  - тестовая карта `4000 0000 0000 0002` → `{"paymentStatus":"failed","status":"awaiting_payment"}`, сообщение «Банк отклонил оплату. Попробуйте другую карту»;
  - любая другая верная карта (например, `4242 4242 4242 4242`) → `{"paymentStatus":"paid","status":"processing"}`.
  - **Данные карты никуда не отправляются** и не хранятся: в PUT уходят только статусы.
- **QR:** QR кодирует `evrika://pay/<orderId>` (тёмный код на светлом фоне в обеих темах, цвета `qrForeground`/`qrBackground` в `AppColorsExtension`). Пока код на экране, `QrPaymentCubit` держит три таймера:
  - каждую секунду — обратный отсчёт от `qrTimeoutSec` («Код действует ещё 1:45»);
  - раз в `qrPollIntervalSec` — `GET /orders/{id}`: стал `paid` → успех;
  - через `qrAutoPayDelaySec` — `FakeAcquirerDataSource` перечитывает заказ и, если он всё ещё `pending`, делает `PUT paid`.
  - Время вышло → сначала проверяется свежий статус (банк мог успеть), иначе `PUT expired`, на экране «Время на оплату истекло» и «Повторить». «Повторить» делает `PUT pending` для того же заказа и запускает таймеры заново.
  - Если пользователь ушёл с экрана QR, cubit закрывается, и все таймеры отменяются.
- **При получении:** заказ создаётся сразу в статусе `processing` с `paymentStatus: pending`.
- Сменить статус вручную тоже можно, опрос QR это подхватит:
  ```bash
  curl -X PUT https://6b1d774b7373e3cd83ed2804.mockapi.io/orders/<id> \
    -H 'Content-Type: application/json' -d '{"paymentStatus":"paid"}'
  ```

### Заказы

- **Вкладка «Заказы»:** `GET /orders?userId={id}&sortBy=createdAt&order=desc`, точное совпадение `userId` перепроверяется, 404 → «У вас пока нет заказов». Карточка: номер, дата, сумма, статус оплаты, «Вручено N из M отправлений». Заказ вручён, когда вручены **все** отправления. Pull-to-refresh.
- **Экран заказа** `/orders/:orderId` (внутри вкладки): сводка, способ оплаты и получения, отправления «12-1» с РЦ, составом и **вертикальной лентой статусов** (`orders/presentation/widgets/shipment_timeline.dart`, свой виджет): пройденные — зелёный кружок с галочкой, текущий — кольцо основного цвета и жирное название, будущие — серый пустой кружок без даты. На текущем «Ожидает покупателя» крупно код получения. Pull-to-refresh.
- **Неоплаченный заказ** (`awaiting_payment`): кнопка «Оплатить заказ» открывает существующую оплату тем же способом: `/checkout/card/:id?repay=1` или `/checkout/qr/:id?repay=1`. С `repay` корзина **не очищается** (в ней уже могут быть другие товары), после оплаты — снова экран заказа.
- **Сами обновляются**, когда появилась сеть и когда заказы изменились в приложении (создан заказ, сменилась оплата): `OrdersChanges` → `WatchOrdersChanges`.

#### Статусы отправления и `history[].data`

| # | `status` | На экране | `data` |
|---|---|---|---|
| 1 | `accepted` | Принят: номер и дата заказа | `{ "orderedAt" }` — номер не хранится: `id` заказа назначает mockapi уже после `POST`, маппер берёт его из `id` |
| 2 | `processed` | Обработан: подтверждён магазином | `{}` |
| 3 | `assembled` | Собран на складе | `{}` |
| 4 | `handed_to_courier` | Передан курьеру | `{ "courierService" }` |
| 5 | `at_sorting_center` | Передан в сортировочный центр | `{ "centerName", "city" }` |
| 6 | `out_for_delivery` | Едет к покупателю | `{ "expectedDate" }` |
| 7 | `awaiting_customer` | Ожидает покупателя: код крупно | `{ "pickupCode", "pickupAddress" }` (самовывоз) или `{ "pickupCode", "windowFrom", "windowTo" }` (доставка) |
| 8 | `delivered` | Вручён | `{ "deliveredAt" }` |

В domain данные статуса — `sealed`-класс `ShipmentStatusDetails` с вариантом на каждый статус, поэтому экран обязан обработать все 8. Поля без значения или не того типа не роняют приложение: строки → `""`, даты → время записи.

#### Имитация логистики

Бэкенда нет, поэтому отправления двигает data-слой (`orders/data/logistics/logistics_simulator.dart`) при каждом обновлении списка или заказа (`fetchOrders` / `fetchOrder`):

1. Двигаются только отправления **оплаченного** заказа (`paymentStatus: paid`) или заказа с оплатой **при получении** (иначе он не поехал бы никогда). Отменённые и завершённые не трогаются.
2. Отправление переходит на **один** следующий статус, если с последней записи `history` прошло **≥ 20 секунд**. Отправления двигаются независимо.
3. Новая запись `history` получает демо-данные (`demo_logistics.dart`): курьерская служба из вымышленного списка (`Evrika Express`, `Dala Courier`, `Steppe Logistics`); СЦ по РЦ отправления (`dc-almaty` → «СЦ Алматы-Север», Алматы и т. д.); ожидаемая дата — завтра; код получения из 6 цифр; адрес пункта — `storeAddress` заказа, при доставке — окно «через час, на 2 часа». Выбор детерминированный (свой хеш от номера заказа и отправления), поэтому у отправления всегда один и тот же код и курьер.
4. Все отправления вручены → `status: completed`; при оплате при получении заодно `paymentStatus: paid`.
5. Результат сохраняется через `PUT /orders/{id}` с `status`, `paymentStatus` и `shipments` целиком. PUT не удался — показываем заказ как был, следующее обновление повторит.

Проверить: оплатить заказ и тянуть экран заказа вниз раз в 20 секунд — лента дойдёт до «Вручён» за 7 шагов (~2,5 минуты).

#### Кэш заказов (offline-first)

| Коробка hive | Ключ | Что лежит |
|---|---|---|
| `orders` | `list:{userId}` | список заказов пользователя |
| `orders` | `item:{orderId}` | открытый заказ |

Формат — `CacheCodec` (`savedAt` + JSON заказов как в mockapi). Экран сначала показывает кэш, потом сеть обновляет экран и кэш. Без сети — кэш + `OfflineBanner` «Нет сети. Обновлено …»; заказ, который ещё не открывали, без сети откроется, если он есть в закэшированном списке. Сеть появилась — данные обновятся сами. Логистика без сети не двигается.

### Главная

- **Карусель акций:** `GET /content?type=banner`, точное совпадение `type`, сортировка по `data.order`, баннер без `imageUrl` пропускается. Виджет свой (`home/presentation/widgets/banner_carousel.dart`): `PageView` без конца (баннер страницы — `index % n`), автопрокрутка раз в 5 с через `Timer.periodic`, пока палец на карусели — пауза, точки — `PageIndicator` из ui_kit. Один баннер — без автопрокрутки и точек.
- **Ссылки** баннеров и уведомлений разбирает `core/router/app_link.dart`: `/catalog/{id}` → вкладка «Каталог» с товарами категории (`go`), `/product/{id}` → карточка поверх экрана (`push`). Незнакомая ссылка или чужой адрес (`https://…`) — тап ничего не делает.
- **«Популярное»** — горизонтальная лента `ProductCard`, тап → карточка товара. Состав: свои товары (`GET /content?type=product`) и DummyJSON (`/products/category/{slug}?limit=50` для `smartphones`, `laptops`, `mobile-accessories`), все 4 запроса параллельно → только товары со скидкой → по убыванию % скидки (при равной — по `id`) → первые 10. Если хотя бы один запрос не прошёл из-за сети, остаётся кэш: неполный список хуже честного «Нет сети».

#### Кэш главной (offline-first)

| Коробка hive | Ключ | Что лежит |
|---|---|---|
| `home` | `banners` | баннеры (`{id, imageUrl, link, order}`) |
| `home` | `popular` | товары «Популярного» (формат как у кэша товаров) |

Формат — `CacheCodec`. Как и в каталоге: сначала кэш, затем сеть; без сети — кэш + `OfflineBanner` с **более старым** из двух времён обновления; сеть появилась — главная обновится сама; pull-to-refresh. Блоки независимы: пришли только баннеры — показываем их.

### Уведомления

- **Колокольчик** в AppBar главной со счётчиком непрочитанных (`CountBadge` из ui_kit, больше 99 — «99+»). **Гость колокольчик не видит**: уведомления привязаны к `userId`; путь `/notifications` защищён, как заказы.
- **Список** (`/notifications`, на весь экран): `GET /content?type=notification&key={userId}&sortBy=createdAt&order=desc`. mockapi ищет подстроку (`key=1` вернёт и `key=10`), поэтому `type` и `key` перепроверяются на точное совпадение; 404 → «Уведомлений пока нет». Запись с незнакомым `kind` не показывается: текста для неё в ARB нет.
- **Тексты** — из ARB по `kind` (ru/kk), сервер хранит только вид и данные: «Заказ №12 оформлен», «Отправление 12-1: Передан курьеру» (статус — тот же перевод, что в ленте статусов).
- **Открыть уведомление** = отметить прочитанным и перейти: по `link`, иначе к заказу `orderId`. Отметка оптимистичная: счётчик уменьшается сразу, затем `PUT /content/{id}` с **полным** `data` и `isRead: true` (PUT заменяет вложенный объект целиком). PUT не прошёл — уведомление снова непрочитанное, SnackBar.
- **Создаются приложением** (`POST /content`, `key` = `userId`, `createdAt` = сейчас):
  - `order_created` — сразу после `POST /orders` (все способы оплаты);
  - `payment_succeeded` — когда оплата картой или QR дала `paid`. Повторное открытие экрана уже оплаченного заказа второго уведомления не создаёт.

  Запрос уходит без ожидания: если он не удался, заказ и оплата всё равно проходят, просто уведомления не будет.
  ```json
  { "type": "notification", "key": "1", "createdAt": "2026-12-13T10:00:00.000Z",
    "data": { "kind": "order_created", "link": null, "orderId": "12", "shipmentId": null, "status": null, "isRead": false } }
  ```
- **Обновляются сами:** после входа (`NotificationsSync` следит за `AuthCubit`; выход очищает список), после создания уведомления в приложении (`NotificationsChanges`), когда появилась сеть, при открытии экрана и pull-to-refresh. Уведомления не кэшируются: без сети — экран ошибки с «Повторить», а колокольчик показывает последнее известное число.

### Заполнение `content`

Данные лежат в `tool/seed/content_seed.json`. Залить их:

```bash
fvm dart run tool/seed_content.dart          # только если content пуст
fvm dart run tool/seed_content.dart --reset  # сначала удалить всё, кроме уведомлений
```
