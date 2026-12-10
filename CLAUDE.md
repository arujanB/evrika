# CLAUDE.md — правила для агента

Проект: **evrika_shop** — Flutter-приложение магазина техники (каталог, корзина, оплата картой / QR / при получении, отслеживание заказа, offline-first).

Я учусь: после каждой задачи кратко объясни по-русски, что ты сделал и зачем (какие файлы, какой слой). Мне нужно понимать каждую строку.

---

## 1. Команды (всегда через FVM!)

Flutter в проекте строго **3.50.0** (зафиксирован через FVM в `.fvmrc`). Никогда не вызывай просто `flutter` или `dart`, а только так:

```bash
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs   # freezed, json, retrofit, injectable
fvm flutter gen-l10n                                            # локализация
fvm flutter analyze                                             # должно быть 0 issues
fvm flutter test
fvm flutter build apk --release
```

## 2. Стек (зафиксирован, не менять без моего согласия)

| Область | Пакет |
|---|---|
| Состояние | `flutter_bloc` (используем **Cubit**) |
| Роутинг | `go_router` (redirect для авторизации, `StatefulShellRoute` для вкладок) |
| Сеть | `dio` + `retrofit`, интерсепторы: токен и логирование |
| Модели | `freezed` + `json_serializable` |
| Кэш | `hive_ce` |
| DI | `get_it` + `injectable` (кодогенерация) |
| Токен | `flutter_secure_storage` |
| Картинки | `cached_network_image` |
| QR | `qr_flutter` |
| Форматирование | `intl`, локализация через `flutter gen-l10n` (ARB) |
| Линтер | `very_good_analysis` или `flutter_lints` |

**Новый пакет можно добавить только после моего согласия**, с обоснованием в одну строку (оно пойдёт в README).

**Flutter 3.50:** встроенный `package:flutter/material.dart` устарел (deprecated). Используй рекомендованную замену по официальному гайду миграции на отдельные пакеты Material/Cupertino. Если не уверен, как правильно, **спроси меня, а не угадывай**. Цель: `flutter analyze` без единого предупреждения.

## 3. Архитектура: Clean Architecture, разбивка по фичам

```
lib/
├── main.dart
├── app/                    # MaterialApp.router, тема, локаль
├── core/
│   ├── di/                 # get_it + injectable
│   ├── network/            # Dio, интерсепторы, проверка сети
│   ├── storage/            # hive_ce, secure storage
│   ├── router/             # go_router
│   ├── theme/              # ThemeData + ThemeExtension (светлая/тёмная)
│   ├── l10n/               # ARB: app_ru.arb, app_kk.arb
│   ├── error/              # Failure, исключения
│   └── utils/              # форматирование цен/дат, Luhn и т.п.
├── ui_kit/                 # общие виджеты: кнопки, ProductCard, Loading/Error/Empty, QuantityStepper
└── features/
    └── <feature>/          # auth, home, catalog, product, cart, checkout, orders, notifications, settings
        ├── data/
        │   ├── datasources/    # remote (retrofit), local (hive)
        │   ├── models/         # DTO (freezed + json_serializable)
        │   ├── mappers/        # DTO → entity
        │   └── repositories/   # реализация репозитория
        ├── domain/
        │   ├── entities/       # freezed, БЕЗ fromJson
        │   ├── repositories/   # абстрактные интерфейсы
        │   └── usecases/       # один use case = одно действие
        └── presentation/
            ├── cubit/          # Cubit + State (freezed)
            ├── pages/
            └── widgets/
```

### Правила слоёв
- `domain` не импортирует Flutter, dio, hive. Только чистый Dart.
- Маппинг DTO → entity только в слое `data`. В UI попадают только entities.
- Репозиторий возвращает entities или `Failure` (не бросает исключения наружу).
- Cubit вызывает только use cases, а не репозитории и не dio напрямую.
- Виджеты не содержат бизнес-логику.

## 4. Offline-first (stale-while-revalidate)
1. Сначала отдаём данные из кэша (hive), если они есть.
2. Затем идём в сеть, обновляем кэш и UI.
3. Без сети показываем кэш + индикатор офлайна + время последнего обновления.
4. Когда сеть появилась, данные обновляются сами.
5. Корзина работает полностью офлайн. Оформление заказа без сети недоступно: понятное сообщение, без падений.

## 5. API
- DummyJSON: товары, категории, авторизация.
- mockapi.io: заказы, отправления, оплата, конфиг (`cashOnDeliveryEnabled`), уведомления, магазины.
- Только бесплатные мок-сервисы. Схему ответов и эндпоинты описываем в README.

## 6. ЗАПРЕТЫ
- ❌ Текст прямо в виджетах. Все строки только через ARB (`AppLocalizations`), на **ru** и **kk**.
- ❌ Цвета и стили прямо в виджетах (`Color(0x...)`, `Colors.red`). Только `Theme.of(context)` / `ThemeExtension`.
- ❌ Готовые пакеты для: карусели баннеров, ленты статусов, маски карты, проверки Луна, свайпа с подтверждением, бейджа колокольчика. **Пишем сами.**
- ❌ `print`. Логирование только через интерсептор dio / logger.
- ❌ Оператор `!` без крайней необходимости.
- ❌ `dynamic`, кроме `Map<String, dynamic>` в JSON.
- ❌ Огромные изменения за раз. Одна задача — одна небольшая логическая часть.
- ❌ Добавлять пакеты, менять стек или архитектуру без моего согласия.

## 7. Как работаем
1. Перед большой задачей сначала покажи план (какие файлы создашь/изменишь), дождись моего «ок».
2. После изменений:
   - `fvm dart run build_runner build --delete-conflicting-outputs` (если трогал freezed/retrofit/injectable)
   - `fvm flutter gen-l10n` (если трогал ARB)
   - `fvm flutter analyze` → **0 issues**
   - `fvm flutter test`
3. Предложи сообщение коммита в формате Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`). Коммиты маленькие и осмысленные.
4. Кратко объясни по-русски, что сделано и почему.

## 8. Тесты (обязательно)
- Unit-тесты use cases и репозиториев (мок зависимостей через `mocktail`, обосновать в README).
- Widget-тест корзины: свайп → диалог → «Отмена» возвращает товар; «Удалить» удаляет.
