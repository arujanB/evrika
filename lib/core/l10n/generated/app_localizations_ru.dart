// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Эврика';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get errorGeneric => 'Что-то пошло не так';

  @override
  String get quantityIncrease => 'Увеличить количество';

  @override
  String get quantityDecrease => 'Уменьшить количество';

  @override
  String get navHome => 'Главная';

  @override
  String get navCatalog => 'Каталог';

  @override
  String get navCart => 'Корзина';

  @override
  String get navOrders => 'Заказы';

  @override
  String get navProfile => 'Профиль';

  @override
  String get stubMessage => 'Раздел в разработке';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeSystem => 'Как в системе';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageKazakh => 'Қазақша';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get authLoginTitle => 'Вход';

  @override
  String get authRegisterTitle => 'Регистрация';

  @override
  String get authIdentifier => 'Email или телефон';

  @override
  String get authIdentifierHint => 'name@mail.kz или +7 701 123 45 67';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authPasswordRepeat => 'Повторите пароль';

  @override
  String get authFirstName => 'Имя';

  @override
  String get authLastName => 'Фамилия';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authSignUp => 'Зарегистрироваться';

  @override
  String get authNoAccount => 'Нет аккаунта? Зарегистрироваться';

  @override
  String get authHaveAccount => 'Уже есть аккаунт? Войти';

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get authErrorRequired => 'Заполните поле';

  @override
  String get authErrorIdentifierFormat =>
      'Введите email или телефон в формате +7 701 123 45 67';

  @override
  String authErrorPasswordShort(int min) {
    return 'Минимум $min символов';
  }

  @override
  String get authErrorPasswordMismatch => 'Пароли не совпадают';

  @override
  String get authErrorInvalidCredentials => 'Неверный email/телефон или пароль';

  @override
  String get authErrorNoNetwork =>
      'Нет подключения к интернету. Проверьте сеть и попробуйте снова';

  @override
  String get authSessionExpired => 'Сессия истекла. Войдите снова';

  @override
  String get authRegisterDemoNotice =>
      'Аккаунт создан (демо). Сервер не сохраняет новых пользователей, поэтому вы вошли под тестовым аккаунтом';

  @override
  String authDemoHint(String email, String password) {
    return 'Демо-вход: $email / $password';
  }

  @override
  String get profileSignIn => 'Войти или зарегистрироваться';

  @override
  String get profileGuestHint => 'Чтобы оформлять и отслеживать заказы';

  @override
  String get profileLogout => 'Выйти';

  @override
  String get profileLogoutConfirm => 'Выйти из аккаунта?';

  @override
  String priceTenge(int price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return '$priceString ₸';
  }

  @override
  String discountBadge(int percent) {
    return '−$percent%';
  }

  @override
  String get offlineBanner => 'Нет сети. Показаны сохранённые данные';

  @override
  String offlineBannerUpdated(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'd MMM, HH:mm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Нет сети. Обновлено $timeString';
  }

  @override
  String get errorNoNetwork => 'Нет подключения к интернету';

  @override
  String get errorNotFound => 'Ничего не нашлось';

  @override
  String get categorySmartphones => 'Смартфоны';

  @override
  String get categoryLaptops => 'Ноутбуки';

  @override
  String get categoryTv => 'Телевизоры';

  @override
  String get categoryAppliances => 'Бытовая техника';

  @override
  String get categoryAudio => 'Аудиотехника';

  @override
  String get categoryAccessories => 'Аксессуары';

  @override
  String get catalogEmpty => 'Категорий пока нет';

  @override
  String get catalogNoProducts => 'В этой категории пока нет товаров';

  @override
  String get stockIn => 'В наличии';

  @override
  String stockLow(int count) {
    return 'Осталось $count шт.';
  }

  @override
  String get stockOut => 'Нет в наличии';

  @override
  String get productDescription => 'Описание';

  @override
  String get productSpecs => 'Характеристики';

  @override
  String productPhoto(int index, int count) {
    return 'Фото $index из $count';
  }

  @override
  String get specBrand => 'Бренд';

  @override
  String get specSku => 'Артикул';

  @override
  String get specWeight => 'Вес';

  @override
  String get specDimensions => 'Габариты';

  @override
  String get specWarranty => 'Гарантия';

  @override
  String get specDiagonal => 'Диагональ';

  @override
  String get specResolution => 'Разрешение';

  @override
  String get specRefreshRate => 'Частота обновления';

  @override
  String get specCapacity => 'Объём';

  @override
  String get specEnergyClass => 'Класс энергопотребления';

  @override
  String get specPower => 'Мощность';

  @override
  String get specConnection => 'Подключение';

  @override
  String get specBatteryLife => 'Время работы от батареи';

  @override
  String badgeOverflow(int max) {
    return '$max+';
  }

  @override
  String get cartSaveError => 'Не удалось сохранить корзину';

  @override
  String get cartAddToCart => 'В корзину';

  @override
  String get cartInCart => 'В корзине';

  @override
  String get cartMaxStock => 'Больше нет на складе';

  @override
  String get cartEmpty => 'Корзина пуста';

  @override
  String get cartToCatalog => 'В каталог';

  @override
  String cartItemsCount(int count) {
    return 'Товары, $count шт.';
  }

  @override
  String get cartDiscount => 'Скидка';

  @override
  String priceMinusTenge(int price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return '−$priceString ₸';
  }

  @override
  String get cartTotal => 'Итого';

  @override
  String get cartCheckout => 'Оформить заказ';

  @override
  String get cartRemoveTitle => 'Удалить товар?';

  @override
  String cartRemoveMessage(String title) {
    return '«$title» будет удалён из корзины';
  }

  @override
  String get cartRemove => 'Удалить';

  @override
  String get checkoutTitle => 'Оформление заказа';

  @override
  String get checkoutDeliveryTitle => 'Способ получения';

  @override
  String get deliveryCourier => 'Доставка';

  @override
  String get deliveryPickup => 'Самовывоз';

  @override
  String get checkoutAddress => 'Адрес доставки';

  @override
  String get checkoutAddressHint => 'Город, улица, дом, квартира';

  @override
  String get checkoutAddressError => 'Укажите адрес полностью';

  @override
  String get checkoutStoreError => 'Выберите магазин';

  @override
  String get checkoutNoStores => 'Магазинов для самовывоза пока нет';

  @override
  String checkoutStoreSubtitle(String city, String hours) {
    return '$city · $hours';
  }

  @override
  String get checkoutPaymentTitle => 'Способ оплаты';

  @override
  String get paymentCard => 'Картой онлайн';

  @override
  String get paymentQr => 'По QR-коду';

  @override
  String get paymentCash => 'При получении';

  @override
  String get checkoutCashUnavailable =>
      'Оплата при получении сейчас недоступна';

  @override
  String get checkoutEmptyCart => 'В корзине нет товаров';

  @override
  String get checkoutConfirm => 'Подтвердить заказ';

  @override
  String get checkoutOffline =>
      'Оформить заказ можно только при подключении к интернету. Корзина сохранена';

  @override
  String get checkoutSubmitOffline =>
      'Нет сети. Заказ не оформлен, попробуйте ещё раз';

  @override
  String get checkoutSubmitError =>
      'Не удалось оформить заказ. Попробуйте ещё раз';

  @override
  String get orderSuccessTitle => 'Заказ оформлен';

  @override
  String orderSuccessNumber(String id) {
    return 'Номер заказа: $id';
  }

  @override
  String get orderSuccessToOrders => 'К заказам';

  @override
  String get cardTitle => 'Оплата картой';

  @override
  String get cardNumber => 'Номер карты';

  @override
  String get cardExpiry => 'Срок действия';

  @override
  String get cardExpiryHint => 'ММ/ГГ';

  @override
  String get cardCvv => 'CVV';

  @override
  String cardPayAmount(String amount) {
    return 'Оплатить $amount';
  }

  @override
  String cardTestHint(String number) {
    return 'Демо: любая карта, верная по алгоритму Луна, оплачивает заказ. Карта $number — отказ банка';
  }

  @override
  String get cardErrorRequired => 'Заполните поле';

  @override
  String get cardErrorNumber => 'Неверный номер карты';

  @override
  String get cardErrorExpiryFormat => 'Введите срок в формате ММ/ГГ';

  @override
  String get cardErrorExpired => 'Срок действия карты истёк';

  @override
  String get cardErrorCvv => 'CVV — 3 цифры на обороте карты';

  @override
  String get paymentDeclined => 'Банк отклонил оплату. Попробуйте другую карту';

  @override
  String get paymentOffline => 'Нет сети. Оплата не прошла, попробуйте ещё раз';

  @override
  String get paymentError => 'Не удалось провести оплату. Попробуйте ещё раз';

  @override
  String get cardNumberHint => '0000 0000 0000 0000';

  @override
  String get qrTitle => 'Оплата по QR';

  @override
  String get qrScanHint => 'Отсканируйте код в приложении банка';

  @override
  String qrTimeLeft(String time) {
    return 'Код действует ещё $time';
  }

  @override
  String get qrWaiting => 'Ждём подтверждения от банка…';

  @override
  String qrDemoHint(int seconds) {
    return 'Демо: «банк» сам оплатит заказ через $seconds с';
  }

  @override
  String get qrExpired => 'Время на оплату истекло';

  @override
  String qrSemantics(String id) {
    return 'QR-код для оплаты заказа $id';
  }

  @override
  String get ordersEmpty => 'У вас пока нет заказов';

  @override
  String orderNumber(String id) {
    return 'Заказ №$id';
  }

  @override
  String orderCreatedAt(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMM y, HH:mm',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Оформлен $dateString';
  }

  @override
  String get paymentStatusPending => 'Ожидает оплаты';

  @override
  String get paymentStatusPaid => 'Оплачен';

  @override
  String get paymentStatusFailed => 'Оплата не прошла';

  @override
  String get paymentStatusExpired => 'Время оплаты истекло';

  @override
  String get paymentStatusOnDelivery => 'Оплата при получении';

  @override
  String get orderStatusCancelled => 'Отменён';

  @override
  String get orderDelivered => 'Заказ вручён';

  @override
  String orderShipmentsDelivered(int delivered, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Вручено $delivered из $total отправлений',
      one: 'Вручено $delivered из $total отправления',
    );
    return '$_temp0';
  }

  @override
  String get shipmentStatusAccepted => 'Принят';

  @override
  String get shipmentStatusProcessed => 'Обработан';

  @override
  String get shipmentStatusAssembled => 'Собран';

  @override
  String get shipmentStatusHandedToCourier => 'Передан курьеру';

  @override
  String get shipmentStatusAtSortingCenter => 'Передан в сортировочный центр';

  @override
  String get shipmentStatusOutForDelivery => 'Едет к покупателю';

  @override
  String get shipmentStatusAwaitingCustomer => 'Ожидает покупателя';

  @override
  String get shipmentStatusDelivered => 'Вручён';

  @override
  String shipmentAcceptedInfo(String number, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMM y',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Заказ №$number от $dateString';
  }

  @override
  String get shipmentProcessedInfo => 'Подтверждён магазином';

  @override
  String get shipmentAssembledInfo => 'Собран на складе';

  @override
  String shipmentCourierInfo(String service) {
    return 'Курьерская служба: $service';
  }

  @override
  String shipmentSortingCenterInfo(String name, String city) {
    return '$name, г. $city';
  }

  @override
  String shipmentExpectedDateInfo(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMMM',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Ожидаемая дата доставки: $dateString';
  }

  @override
  String get shipmentPickupCode => 'Код получения';

  @override
  String shipmentPickupAddress(String address) {
    return 'Пункт выдачи: $address';
  }

  @override
  String shipmentDeliveryWindow(DateTime from, DateTime to) {
    final intl.DateFormat fromDateFormat = intl.DateFormat(
      'd MMM, HH:mm',
      localeName,
    );
    final String fromString = fromDateFormat.format(from);
    final intl.DateFormat toDateFormat = intl.DateFormat('HH:mm', localeName);
    final String toString = toDateFormat.format(to);

    return 'Окно доставки: $fromString–$toString';
  }

  @override
  String shipmentDeliveredInfo(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMM y, HH:mm',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Вручён $dateString';
  }

  @override
  String shipmentStatusTime(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'd MMM, HH:mm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String get shipmentStepDone => 'пройден';

  @override
  String get shipmentStepCurrent => 'текущий статус';

  @override
  String get shipmentStepUpcoming => 'впереди';

  @override
  String get orderPay => 'Оплатить заказ';

  @override
  String orderPaymentMethodInfo(String method) {
    return 'Оплата: $method';
  }

  @override
  String orderPickupAt(String address) {
    return 'Самовывоз: $address';
  }

  @override
  String orderDeliveryTo(String address) {
    return 'Доставка: $address';
  }

  @override
  String shipmentTitle(String number) {
    return 'Отправление $number';
  }

  @override
  String shipmentDc(String city) {
    return 'РЦ $city';
  }

  @override
  String get dcAlmaty => 'Алматы';

  @override
  String get dcAstana => 'Астана';

  @override
  String get dcShymkent => 'Шымкент';

  @override
  String orderItemLine(int quantity, int price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return '$quantity × $priceString ₸';
  }

  @override
  String get homePopular => 'Популярное';

  @override
  String get homeEmpty => 'Пока здесь пусто';

  @override
  String homeBannerLabel(int index, int count) {
    return 'Акция $index из $count';
  }

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsEmpty => 'Уведомлений пока нет';

  @override
  String get notificationsUnread => 'Не прочитано';

  @override
  String get notificationsMarkReadFailed =>
      'Не удалось отметить уведомление прочитанным. Проверьте подключение';

  @override
  String notificationDate(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'd MMM, HH:mm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return '$timeString';
  }

  @override
  String notificationOrderCreatedTitle(String orderId) {
    return 'Заказ №$orderId оформлен';
  }

  @override
  String get notificationOrderCreatedBody =>
      'Следите за статусом в разделе «Заказы»';

  @override
  String notificationPaymentSucceededTitle(String orderId) {
    return 'Заказ №$orderId оплачен';
  }

  @override
  String get notificationPaymentSucceededBody =>
      'Спасибо! Мы начали собирать заказ';

  @override
  String notificationPaymentFailedTitle(String orderId) {
    return 'Оплата заказа №$orderId не прошла';
  }

  @override
  String get notificationPaymentFailedBody =>
      'Попробуйте оплатить ещё раз на странице заказа';

  @override
  String notificationShipmentStatusTitle(String shipment, String status) {
    return 'Отправление $shipment: $status';
  }

  @override
  String notificationShipmentUpdatedTitle(String shipment) {
    return 'Отправление $shipment обновлено';
  }

  @override
  String get notificationShipmentStatusBody =>
      'Подробности — на странице заказа';

  @override
  String get notificationPromoTitle => 'Новая акция';

  @override
  String get notificationPromoBody => 'Загляните — скидки уже ждут';
}
