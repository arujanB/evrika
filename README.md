# evrika_shop

Flutter-приложение магазина техники: каталог, корзина, оплата, отслеживание заказа, offline-first.

## Запуск

Flutter зафиксирован через FVM (`.fvmrc`, 3.50.0).

```bash
fvm flutter pub get
fvm flutter gen-l10n
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter run
```

## Зависимости

Основной стек описан в `CLAUDE.md`. Пакеты сверх него:

| Пакет | Зачем |
|---|---|
| `hive_ce_flutter` | `Hive.initFlutter()`: инициализирует hive_ce в папке приложения на устройстве. |
| `hive_ce_generator` (dev) | Генерирует адаптеры hive_ce, чтобы не писать сериализацию для кэша руками. |
| `mocktail` (dev) | Моки зависимостей в unit-тестах без кодогенерации (в отличие от mockito). |
| `cupertino_ui` | В Flutter 3.50 `GlobalCupertinoLocalizations` переехал из `flutter_localizations` сюда. |

## Локализация

ARB-файлы лежат в `lib/core/l10n/` (`app_ru.arb` — шаблон, `app_kk.arb`), код генерируется в `lib/core/l10n/generated/` (настройки в `l10n.yaml`).
