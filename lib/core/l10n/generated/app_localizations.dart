import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('kk'),
    Locale('ru'),
  ];

  /// Название приложения
  ///
  /// In ru, this message translates to:
  /// **'Эврика'**
  String get appTitle;

  /// Кнопка повторной попытки в ErrorView
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get commonRetry;

  /// Общий текст ошибки по умолчанию
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так'**
  String get errorGeneric;

  /// Подсказка кнопки «+» в QuantityStepper
  ///
  /// In ru, this message translates to:
  /// **'Увеличить количество'**
  String get quantityIncrease;

  /// Подсказка кнопки «−» в QuantityStepper
  ///
  /// In ru, this message translates to:
  /// **'Уменьшить количество'**
  String get quantityDecrease;

  /// Вкладка нижней панели: главная
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navHome;

  /// Вкладка нижней панели: каталог
  ///
  /// In ru, this message translates to:
  /// **'Каталог'**
  String get navCatalog;

  /// Вкладка нижней панели: корзина
  ///
  /// In ru, this message translates to:
  /// **'Корзина'**
  String get navCart;

  /// Вкладка нижней панели: заказы
  ///
  /// In ru, this message translates to:
  /// **'Заказы'**
  String get navOrders;

  /// Вкладка нижней панели: профиль
  ///
  /// In ru, this message translates to:
  /// **'Профиль'**
  String get navProfile;

  /// Текст заглушки на ещё не готовых экранах
  ///
  /// In ru, this message translates to:
  /// **'Раздел в разработке'**
  String get stubMessage;

  /// Заголовок экрана настроек и пункт в профиле
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settingsTitle;

  /// Секция выбора темы
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get settingsTheme;

  /// Светлая тема
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// Тёмная тема
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// Тема как в настройках устройства
  ///
  /// In ru, this message translates to:
  /// **'Как в системе'**
  String get themeSystem;

  /// Секция выбора языка
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get settingsLanguage;

  /// Название русского языка (на самом языке, чтобы его было легко найти)
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get languageRussian;

  /// Название казахского языка (на самом языке, чтобы его было легко найти)
  ///
  /// In ru, this message translates to:
  /// **'Қазақша'**
  String get languageKazakh;

  /// Кнопка отмены в диалогах
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get commonCancel;

  /// Заголовок экрана входа
  ///
  /// In ru, this message translates to:
  /// **'Вход'**
  String get authLoginTitle;

  /// Заголовок экрана регистрации
  ///
  /// In ru, this message translates to:
  /// **'Регистрация'**
  String get authRegisterTitle;

  /// Поле логина: email или телефон
  ///
  /// In ru, this message translates to:
  /// **'Email или телефон'**
  String get authIdentifier;

  /// Подсказка-пример в поле логина
  ///
  /// In ru, this message translates to:
  /// **'name@mail.kz или +7 701 123 45 67'**
  String get authIdentifierHint;

  /// Поле пароля
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get authPassword;

  /// Поле повтора пароля при регистрации
  ///
  /// In ru, this message translates to:
  /// **'Повторите пароль'**
  String get authPasswordRepeat;

  /// Поле имени
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get authFirstName;

  /// Поле фамилии
  ///
  /// In ru, this message translates to:
  /// **'Фамилия'**
  String get authLastName;

  /// Кнопка входа
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get authSignIn;

  /// Кнопка регистрации
  ///
  /// In ru, this message translates to:
  /// **'Зарегистрироваться'**
  String get authSignUp;

  /// Ссылка с экрана входа на регистрацию
  ///
  /// In ru, this message translates to:
  /// **'Нет аккаунта? Зарегистрироваться'**
  String get authNoAccount;

  /// Ссылка с экрана регистрации на вход
  ///
  /// In ru, this message translates to:
  /// **'Уже есть аккаунт? Войти'**
  String get authHaveAccount;

  /// Подсказка кнопки-глаза
  ///
  /// In ru, this message translates to:
  /// **'Показать пароль'**
  String get authShowPassword;

  /// Подсказка кнопки-глаза
  ///
  /// In ru, this message translates to:
  /// **'Скрыть пароль'**
  String get authHidePassword;

  /// Ошибка: пустое поле
  ///
  /// In ru, this message translates to:
  /// **'Заполните поле'**
  String get authErrorRequired;

  /// Ошибка: неверный формат email/телефона
  ///
  /// In ru, this message translates to:
  /// **'Введите email или телефон в формате +7 701 123 45 67'**
  String get authErrorIdentifierFormat;

  /// Ошибка: короткий пароль
  ///
  /// In ru, this message translates to:
  /// **'Минимум {min} символов'**
  String authErrorPasswordShort(int min);

  /// Ошибка: повтор пароля не совпал
  ///
  /// In ru, this message translates to:
  /// **'Пароли не совпадают'**
  String get authErrorPasswordMismatch;

  /// Ошибка входа: пользователь не найден или пароль неверный
  ///
  /// In ru, this message translates to:
  /// **'Неверный email/телефон или пароль'**
  String get authErrorInvalidCredentials;

  /// Ошибка: нет сети
  ///
  /// In ru, this message translates to:
  /// **'Нет подключения к интернету. Проверьте сеть и попробуйте снова'**
  String get authErrorNoNetwork;

  /// Баннер на экране входа после истечения сессии
  ///
  /// In ru, this message translates to:
  /// **'Сессия истекла. Войдите снова'**
  String get authSessionExpired;

  /// SnackBar после регистрации
  ///
  /// In ru, this message translates to:
  /// **'Аккаунт создан (демо). Сервер не сохраняет новых пользователей, поэтому вы вошли под тестовым аккаунтом'**
  String get authRegisterDemoNotice;

  /// Подсказка с данными тестового пользователя на экране входа
  ///
  /// In ru, this message translates to:
  /// **'Демо-вход: {email} / {password}'**
  String authDemoHint(String email, String password);

  /// Пункт профиля для гостя
  ///
  /// In ru, this message translates to:
  /// **'Войти или зарегистрироваться'**
  String get profileSignIn;

  /// Пояснение под «Войти» в профиле
  ///
  /// In ru, this message translates to:
  /// **'Чтобы оформлять и отслеживать заказы'**
  String get profileGuestHint;

  /// Пункт профиля и кнопка в диалоге выхода
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get profileLogout;

  /// Заголовок диалога подтверждения выхода
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта?'**
  String get profileLogoutConfirm;

  /// Цена в тенге, с разделителями разрядов по локали
  ///
  /// In ru, this message translates to:
  /// **'{price} ₸'**
  String priceTenge(int price);

  /// Бейдж скидки на фото товара
  ///
  /// In ru, this message translates to:
  /// **'−{percent}%'**
  String discountBadge(int percent);

  /// Баннер офлайна, когда время обновления неизвестно
  ///
  /// In ru, this message translates to:
  /// **'Нет сети. Показаны сохранённые данные'**
  String get offlineBanner;

  /// Баннер офлайна со временем последнего обновления данных
  ///
  /// In ru, this message translates to:
  /// **'Нет сети. Обновлено {time}'**
  String offlineBannerUpdated(DateTime time);

  /// Ошибка: нет сети (общая, для экранов данных)
  ///
  /// In ru, this message translates to:
  /// **'Нет подключения к интернету'**
  String get errorNoNetwork;

  /// Ошибка: запрошенного нет на сервере (404)
  ///
  /// In ru, this message translates to:
  /// **'Ничего не нашлось'**
  String get errorNotFound;

  /// Категория
  ///
  /// In ru, this message translates to:
  /// **'Смартфоны'**
  String get categorySmartphones;

  /// Категория
  ///
  /// In ru, this message translates to:
  /// **'Ноутбуки'**
  String get categoryLaptops;

  /// Категория
  ///
  /// In ru, this message translates to:
  /// **'Телевизоры'**
  String get categoryTv;

  /// Категория
  ///
  /// In ru, this message translates to:
  /// **'Бытовая техника'**
  String get categoryAppliances;

  /// Категория
  ///
  /// In ru, this message translates to:
  /// **'Аудиотехника'**
  String get categoryAudio;

  /// Категория
  ///
  /// In ru, this message translates to:
  /// **'Аксессуары'**
  String get categoryAccessories;

  /// Пустой каталог
  ///
  /// In ru, this message translates to:
  /// **'Категорий пока нет'**
  String get catalogEmpty;

  /// Пустая категория
  ///
  /// In ru, this message translates to:
  /// **'В этой категории пока нет товаров'**
  String get catalogNoProducts;

  /// Товар в наличии
  ///
  /// In ru, this message translates to:
  /// **'В наличии'**
  String get stockIn;

  /// Товара мало
  ///
  /// In ru, this message translates to:
  /// **'Осталось {count} шт.'**
  String stockLow(int count);

  /// Товара нет
  ///
  /// In ru, this message translates to:
  /// **'Нет в наличии'**
  String get stockOut;

  /// Заголовок блока описания
  ///
  /// In ru, this message translates to:
  /// **'Описание'**
  String get productDescription;

  /// Заголовок блока характеристик
  ///
  /// In ru, this message translates to:
  /// **'Характеристики'**
  String get productSpecs;

  /// Подпись фото галереи для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'Фото {index} из {count}'**
  String productPhoto(int index, int count);

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Бренд'**
  String get specBrand;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Артикул'**
  String get specSku;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Вес'**
  String get specWeight;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Габариты'**
  String get specDimensions;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Гарантия'**
  String get specWarranty;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Диагональ'**
  String get specDiagonal;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Разрешение'**
  String get specResolution;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Частота обновления'**
  String get specRefreshRate;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Объём'**
  String get specCapacity;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Класс энергопотребления'**
  String get specEnergyClass;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Мощность'**
  String get specPower;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Подключение'**
  String get specConnection;

  /// Подпись характеристики товара (по key)
  ///
  /// In ru, this message translates to:
  /// **'Время работы от батареи'**
  String get specBatteryLife;

  /// Бейдж-счётчик, когда число больше максимума: «99+»
  ///
  /// In ru, this message translates to:
  /// **'{max}+'**
  String badgeOverflow(int max);

  /// SnackBar: ошибка записи корзины в хранилище
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить корзину'**
  String get cartSaveError;

  /// Кнопка на карточке товара
  ///
  /// In ru, this message translates to:
  /// **'В корзину'**
  String get cartAddToCart;

  /// Подпись рядом со счётчиком на карточке, когда товар уже в корзине
  ///
  /// In ru, this message translates to:
  /// **'В корзине'**
  String get cartInCart;

  /// Подсказка: в корзине уже весь остаток товара
  ///
  /// In ru, this message translates to:
  /// **'Больше нет на складе'**
  String get cartMaxStock;

  /// Пустая корзина
  ///
  /// In ru, this message translates to:
  /// **'Корзина пуста'**
  String get cartEmpty;

  /// Кнопка в пустой корзине
  ///
  /// In ru, this message translates to:
  /// **'В каталог'**
  String get cartToCatalog;

  /// Строка итогов: сколько штук и сумма без скидки
  ///
  /// In ru, this message translates to:
  /// **'Товары, {count} шт.'**
  String cartItemsCount(int count);

  /// Строка итогов: скидка
  ///
  /// In ru, this message translates to:
  /// **'Скидка'**
  String get cartDiscount;

  /// Сумма скидки со знаком минус
  ///
  /// In ru, this message translates to:
  /// **'−{price} ₸'**
  String priceMinusTenge(int price);

  /// Строка итогов: к оплате
  ///
  /// In ru, this message translates to:
  /// **'Итого'**
  String get cartTotal;

  /// Кнопка перехода к оформлению заказа
  ///
  /// In ru, this message translates to:
  /// **'Оформить заказ'**
  String get cartCheckout;

  /// Заголовок диалога удаления из корзины
  ///
  /// In ru, this message translates to:
  /// **'Удалить товар?'**
  String get cartRemoveTitle;

  /// Текст диалога удаления из корзины
  ///
  /// In ru, this message translates to:
  /// **'«{title}» будет удалён из корзины'**
  String cartRemoveMessage(String title);

  /// Кнопка подтверждения удаления и подпись под свайпом
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get cartRemove;

  /// Заголовок экрана оформления заказа
  ///
  /// In ru, this message translates to:
  /// **'Оформление заказа'**
  String get checkoutTitle;

  /// Секция оформления: доставка или самовывоз
  ///
  /// In ru, this message translates to:
  /// **'Способ получения'**
  String get checkoutDeliveryTitle;

  /// Способ получения: курьером по адресу
  ///
  /// In ru, this message translates to:
  /// **'Доставка'**
  String get deliveryCourier;

  /// Способ получения: из магазина
  ///
  /// In ru, this message translates to:
  /// **'Самовывоз'**
  String get deliveryPickup;

  /// Поле адреса
  ///
  /// In ru, this message translates to:
  /// **'Адрес доставки'**
  String get checkoutAddress;

  /// Подсказка в поле адреса
  ///
  /// In ru, this message translates to:
  /// **'Город, улица, дом, квартира'**
  String get checkoutAddressHint;

  /// Ошибка: адрес пустой или слишком короткий
  ///
  /// In ru, this message translates to:
  /// **'Укажите адрес полностью'**
  String get checkoutAddressError;

  /// Ошибка: самовывоз без магазина
  ///
  /// In ru, this message translates to:
  /// **'Выберите магазин'**
  String get checkoutStoreError;

  /// Список магазинов пуст
  ///
  /// In ru, this message translates to:
  /// **'Магазинов для самовывоза пока нет'**
  String get checkoutNoStores;

  /// Подпись магазина: город и часы работы
  ///
  /// In ru, this message translates to:
  /// **'{city} · {hours}'**
  String checkoutStoreSubtitle(String city, String hours);

  /// Секция выбора оплаты
  ///
  /// In ru, this message translates to:
  /// **'Способ оплаты'**
  String get checkoutPaymentTitle;

  /// Способ оплаты
  ///
  /// In ru, this message translates to:
  /// **'Картой онлайн'**
  String get paymentCard;

  /// Способ оплаты
  ///
  /// In ru, this message translates to:
  /// **'По QR-коду'**
  String get paymentQr;

  /// Способ оплаты: наличными или картой курьеру/в магазине
  ///
  /// In ru, this message translates to:
  /// **'При получении'**
  String get paymentCash;

  /// Ошибка: наличные выключили, пока экран был открыт
  ///
  /// In ru, this message translates to:
  /// **'Оплата при получении сейчас недоступна'**
  String get checkoutCashUnavailable;

  /// Ошибка: оформление с пустой корзиной
  ///
  /// In ru, this message translates to:
  /// **'В корзине нет товаров'**
  String get checkoutEmptyCart;

  /// Кнопка создания заказа
  ///
  /// In ru, this message translates to:
  /// **'Подтвердить заказ'**
  String get checkoutConfirm;

  /// Экран оформления без сети
  ///
  /// In ru, this message translates to:
  /// **'Оформить заказ можно только при подключении к интернету. Корзина сохранена'**
  String get checkoutOffline;

  /// SnackBar: сеть пропала при создании заказа
  ///
  /// In ru, this message translates to:
  /// **'Нет сети. Заказ не оформлен, попробуйте ещё раз'**
  String get checkoutSubmitOffline;

  /// SnackBar: ошибка сервера при создании заказа
  ///
  /// In ru, this message translates to:
  /// **'Не удалось оформить заказ. Попробуйте ещё раз'**
  String get checkoutSubmitError;

  /// Экран после успешного оформления
  ///
  /// In ru, this message translates to:
  /// **'Заказ оформлен'**
  String get orderSuccessTitle;

  /// Номер созданного заказа
  ///
  /// In ru, this message translates to:
  /// **'Номер заказа: {id}'**
  String orderSuccessNumber(String id);

  /// Кнопка на экране «Заказ оформлен»
  ///
  /// In ru, this message translates to:
  /// **'К заказам'**
  String get orderSuccessToOrders;

  /// Заголовок экрана оплаты картой
  ///
  /// In ru, this message translates to:
  /// **'Оплата картой'**
  String get cardTitle;

  /// Поле номера карты
  ///
  /// In ru, this message translates to:
  /// **'Номер карты'**
  String get cardNumber;

  /// Поле срока действия карты
  ///
  /// In ru, this message translates to:
  /// **'Срок действия'**
  String get cardExpiry;

  /// Подсказка формата срока действия: месяц/год
  ///
  /// In ru, this message translates to:
  /// **'ММ/ГГ'**
  String get cardExpiryHint;

  /// Поле кода на обороте карты
  ///
  /// In ru, this message translates to:
  /// **'CVV'**
  String get cardCvv;

  /// Кнопка оплаты с суммой («Оплатить 699 980 ₸»)
  ///
  /// In ru, this message translates to:
  /// **'Оплатить {amount}'**
  String cardPayAmount(String amount);

  /// Подсказка о тестовых картах на экране оплаты
  ///
  /// In ru, this message translates to:
  /// **'Демо: любая карта, верная по алгоритму Луна, оплачивает заказ. Карта {number} — отказ банка'**
  String cardTestHint(String number);

  /// Ошибка: пустое поле карты
  ///
  /// In ru, this message translates to:
  /// **'Заполните поле'**
  String get cardErrorRequired;

  /// Ошибка: не 16 цифр или не проходит проверку Луна
  ///
  /// In ru, this message translates to:
  /// **'Неверный номер карты'**
  String get cardErrorNumber;

  /// Ошибка: неверный формат или месяц
  ///
  /// In ru, this message translates to:
  /// **'Введите срок в формате ММ/ГГ'**
  String get cardErrorExpiryFormat;

  /// Ошибка: срок карты в прошлом
  ///
  /// In ru, this message translates to:
  /// **'Срок действия карты истёк'**
  String get cardErrorExpired;

  /// Ошибка: неверный CVV
  ///
  /// In ru, this message translates to:
  /// **'CVV — 3 цифры на обороте карты'**
  String get cardErrorCvv;

  /// Отказ банка при оплате
  ///
  /// In ru, this message translates to:
  /// **'Банк отклонил оплату. Попробуйте другую карту'**
  String get paymentDeclined;

  /// Ошибка сети при оплате
  ///
  /// In ru, this message translates to:
  /// **'Нет сети. Оплата не прошла, попробуйте ещё раз'**
  String get paymentOffline;

  /// Ошибка сервера при оплате
  ///
  /// In ru, this message translates to:
  /// **'Не удалось провести оплату. Попробуйте ещё раз'**
  String get paymentError;

  /// Подсказка формата в поле номера карты
  ///
  /// In ru, this message translates to:
  /// **'0000 0000 0000 0000'**
  String get cardNumberHint;

  /// Заголовок экрана оплаты по QR
  ///
  /// In ru, this message translates to:
  /// **'Оплата по QR'**
  String get qrTitle;

  /// Подсказка над QR-кодом
  ///
  /// In ru, this message translates to:
  /// **'Отсканируйте код в приложении банка'**
  String get qrScanHint;

  /// Обратный отсчёт действия QR, time — «1:45»
  ///
  /// In ru, this message translates to:
  /// **'Код действует ещё {time}'**
  String qrTimeLeft(String time);

  /// Статус под QR-кодом
  ///
  /// In ru, this message translates to:
  /// **'Ждём подтверждения от банка…'**
  String get qrWaiting;

  /// Подсказка об имитации оплаты
  ///
  /// In ru, this message translates to:
  /// **'Демо: «банк» сам оплатит заказ через {seconds} с'**
  String qrDemoHint(int seconds);

  /// QR-код больше не действует
  ///
  /// In ru, this message translates to:
  /// **'Время на оплату истекло'**
  String get qrExpired;

  /// Описание QR-кода для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'QR-код для оплаты заказа {id}'**
  String qrSemantics(String id);

  /// Пустой список заказов
  ///
  /// In ru, this message translates to:
  /// **'У вас пока нет заказов'**
  String get ordersEmpty;

  /// Номер заказа в заголовке
  ///
  /// In ru, this message translates to:
  /// **'Заказ №{id}'**
  String orderNumber(String id);

  /// Дата и время оформления заказа
  ///
  /// In ru, this message translates to:
  /// **'Оформлен {date}'**
  String orderCreatedAt(DateTime date);

  /// Статус оплаты: не оплачен
  ///
  /// In ru, this message translates to:
  /// **'Ожидает оплаты'**
  String get paymentStatusPending;

  /// Статус оплаты: оплачен
  ///
  /// In ru, this message translates to:
  /// **'Оплачен'**
  String get paymentStatusPaid;

  /// Статус оплаты: банк отклонил
  ///
  /// In ru, this message translates to:
  /// **'Оплата не прошла'**
  String get paymentStatusFailed;

  /// Статус оплаты: QR истёк
  ///
  /// In ru, this message translates to:
  /// **'Время оплаты истекло'**
  String get paymentStatusExpired;

  /// Статус оплаты: наличными при получении, ещё не оплачен
  ///
  /// In ru, this message translates to:
  /// **'Оплата при получении'**
  String get paymentStatusOnDelivery;

  /// Заказ отменён
  ///
  /// In ru, this message translates to:
  /// **'Отменён'**
  String get orderStatusCancelled;

  /// Все отправления заказа вручены
  ///
  /// In ru, this message translates to:
  /// **'Заказ вручён'**
  String get orderDelivered;

  /// Сколько отправлений заказа вручено
  ///
  /// In ru, this message translates to:
  /// **'{total, plural, one{Вручено {delivered} из {total} отправления} other{Вручено {delivered} из {total} отправлений}}'**
  String orderShipmentsDelivered(int delivered, int total);

  /// Статус отправления 1/8
  ///
  /// In ru, this message translates to:
  /// **'Принят'**
  String get shipmentStatusAccepted;

  /// Статус отправления 2/8
  ///
  /// In ru, this message translates to:
  /// **'Обработан'**
  String get shipmentStatusProcessed;

  /// Статус отправления 3/8
  ///
  /// In ru, this message translates to:
  /// **'Собран'**
  String get shipmentStatusAssembled;

  /// Статус отправления 4/8
  ///
  /// In ru, this message translates to:
  /// **'Передан курьеру'**
  String get shipmentStatusHandedToCourier;

  /// Статус отправления 5/8
  ///
  /// In ru, this message translates to:
  /// **'Передан в сортировочный центр'**
  String get shipmentStatusAtSortingCenter;

  /// Статус отправления 6/8
  ///
  /// In ru, this message translates to:
  /// **'Едет к покупателю'**
  String get shipmentStatusOutForDelivery;

  /// Статус отправления 7/8
  ///
  /// In ru, this message translates to:
  /// **'Ожидает покупателя'**
  String get shipmentStatusAwaitingCustomer;

  /// Статус отправления 8/8
  ///
  /// In ru, this message translates to:
  /// **'Вручён'**
  String get shipmentStatusDelivered;

  /// Данные статуса «Принят»: номер и дата заказа
  ///
  /// In ru, this message translates to:
  /// **'Заказ №{number} от {date}'**
  String shipmentAcceptedInfo(String number, DateTime date);

  /// Данные статуса «Обработан»
  ///
  /// In ru, this message translates to:
  /// **'Подтверждён магазином'**
  String get shipmentProcessedInfo;

  /// Данные статуса «Собран»
  ///
  /// In ru, this message translates to:
  /// **'Собран на складе'**
  String get shipmentAssembledInfo;

  /// Данные статуса «Передан курьеру»
  ///
  /// In ru, this message translates to:
  /// **'Курьерская служба: {service}'**
  String shipmentCourierInfo(String service);

  /// Данные статуса «Передан в сортировочный центр»: название и город
  ///
  /// In ru, this message translates to:
  /// **'{name}, г. {city}'**
  String shipmentSortingCenterInfo(String name, String city);

  /// Данные статуса «Едет к покупателю»
  ///
  /// In ru, this message translates to:
  /// **'Ожидаемая дата доставки: {date}'**
  String shipmentExpectedDateInfo(DateTime date);

  /// Подпись над крупным кодом получения
  ///
  /// In ru, this message translates to:
  /// **'Код получения'**
  String get shipmentPickupCode;

  /// Адрес магазина самовывоза
  ///
  /// In ru, this message translates to:
  /// **'Пункт выдачи: {address}'**
  String shipmentPickupAddress(String address);

  /// Окно курьерской доставки
  ///
  /// In ru, this message translates to:
  /// **'Окно доставки: {from}–{to}'**
  String shipmentDeliveryWindow(DateTime from, DateTime to);

  /// Данные статуса «Вручён»: дата вручения
  ///
  /// In ru, this message translates to:
  /// **'Вручён {date}'**
  String shipmentDeliveredInfo(DateTime date);

  /// Когда отправление получило статус
  ///
  /// In ru, this message translates to:
  /// **'{time}'**
  String shipmentStatusTime(DateTime time);

  /// Для экранного диктора: статус уже пройден
  ///
  /// In ru, this message translates to:
  /// **'пройден'**
  String get shipmentStepDone;

  /// Для экранного диктора: текущий статус
  ///
  /// In ru, this message translates to:
  /// **'текущий статус'**
  String get shipmentStepCurrent;

  /// Для экранного диктора: статус ещё впереди
  ///
  /// In ru, this message translates to:
  /// **'впереди'**
  String get shipmentStepUpcoming;

  /// Кнопка оплаты неоплаченного заказа
  ///
  /// In ru, this message translates to:
  /// **'Оплатить заказ'**
  String get orderPay;

  /// Способ оплаты в деталях заказа
  ///
  /// In ru, this message translates to:
  /// **'Оплата: {method}'**
  String orderPaymentMethodInfo(String method);

  /// Способ получения — самовывоз из магазина
  ///
  /// In ru, this message translates to:
  /// **'Самовывоз: {address}'**
  String orderPickupAt(String address);

  /// Способ получения — доставка по адресу
  ///
  /// In ru, this message translates to:
  /// **'Доставка: {address}'**
  String orderDeliveryTo(String address);

  /// Заголовок отправления, номер вида 12-1
  ///
  /// In ru, this message translates to:
  /// **'Отправление {number}'**
  String shipmentTitle(String number);

  /// Распределительный центр, откуда едет отправление
  ///
  /// In ru, this message translates to:
  /// **'РЦ {city}'**
  String shipmentDc(String city);

  /// Город РЦ dc-almaty
  ///
  /// In ru, this message translates to:
  /// **'Алматы'**
  String get dcAlmaty;

  /// Город РЦ dc-astana
  ///
  /// In ru, this message translates to:
  /// **'Астана'**
  String get dcAstana;

  /// Город РЦ dc-shymkent
  ///
  /// In ru, this message translates to:
  /// **'Шымкент'**
  String get dcShymkent;

  /// Количество и цена товара в отправлении
  ///
  /// In ru, this message translates to:
  /// **'{quantity} × {price} ₸'**
  String orderItemLine(int quantity, int price);

  /// Заголовок блока товаров со скидкой на главной
  ///
  /// In ru, this message translates to:
  /// **'Популярное'**
  String get homePopular;

  /// Главная: нет ни баннеров, ни популярных товаров
  ///
  /// In ru, this message translates to:
  /// **'Пока здесь пусто'**
  String get homeEmpty;

  /// Описание баннера для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'Акция {index} из {count}'**
  String homeBannerLabel(int index, int count);

  /// Заголовок экрана уведомлений и подсказка колокольчика
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notificationsTitle;

  /// Экран уведомлений: список пуст
  ///
  /// In ru, this message translates to:
  /// **'Уведомлений пока нет'**
  String get notificationsEmpty;

  /// Подпись точки непрочитанного уведомления для экранного диктора
  ///
  /// In ru, this message translates to:
  /// **'Не прочитано'**
  String get notificationsUnread;

  /// SnackBar: PUT прочтения не прошёл
  ///
  /// In ru, this message translates to:
  /// **'Не удалось отметить уведомление прочитанным. Проверьте подключение'**
  String get notificationsMarkReadFailed;

  /// Дата и время уведомления в списке
  ///
  /// In ru, this message translates to:
  /// **'{time}'**
  String notificationDate(DateTime time);

  /// Уведомление order_created: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Заказ №{orderId} оформлен'**
  String notificationOrderCreatedTitle(String orderId);

  /// Уведомление order_created: текст
  ///
  /// In ru, this message translates to:
  /// **'Следите за статусом в разделе «Заказы»'**
  String get notificationOrderCreatedBody;

  /// Уведомление payment_succeeded: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Заказ №{orderId} оплачен'**
  String notificationPaymentSucceededTitle(String orderId);

  /// Уведомление payment_succeeded: текст
  ///
  /// In ru, this message translates to:
  /// **'Спасибо! Мы начали собирать заказ'**
  String get notificationPaymentSucceededBody;

  /// Уведомление payment_failed: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Оплата заказа №{orderId} не прошла'**
  String notificationPaymentFailedTitle(String orderId);

  /// Уведомление payment_failed: текст
  ///
  /// In ru, this message translates to:
  /// **'Попробуйте оплатить ещё раз на странице заказа'**
  String get notificationPaymentFailedBody;

  /// Уведомление shipment_status: заголовок; status — название статуса
  ///
  /// In ru, this message translates to:
  /// **'Отправление {shipment}: {status}'**
  String notificationShipmentStatusTitle(String shipment, String status);

  /// Уведомление shipment_status без статуса: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Отправление {shipment} обновлено'**
  String notificationShipmentUpdatedTitle(String shipment);

  /// Уведомление shipment_status: текст
  ///
  /// In ru, this message translates to:
  /// **'Подробности — на странице заказа'**
  String get notificationShipmentStatusBody;

  /// Уведомление promo: заголовок
  ///
  /// In ru, this message translates to:
  /// **'Новая акция'**
  String get notificationPromoTitle;

  /// Уведомление promo: текст
  ///
  /// In ru, this message translates to:
  /// **'Загляните — скидки уже ждут'**
  String get notificationPromoBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
