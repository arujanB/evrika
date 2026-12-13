// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Эврика';

  @override
  String get commonRetry => 'Қайталау';

  @override
  String get errorGeneric => 'Бірдеңе дұрыс болмады';

  @override
  String get quantityIncrease => 'Санын көбейту';

  @override
  String get quantityDecrease => 'Санын азайту';

  @override
  String get navHome => 'Басты бет';

  @override
  String get navCatalog => 'Каталог';

  @override
  String get navCart => 'Себет';

  @override
  String get navOrders => 'Тапсырыстар';

  @override
  String get navProfile => 'Профиль';

  @override
  String get stubMessage => 'Бөлім әзірленуде';

  @override
  String get settingsTitle => 'Баптаулар';

  @override
  String get settingsTheme => 'Тақырып';

  @override
  String get themeLight => 'Ашық';

  @override
  String get themeDark => 'Қараңғы';

  @override
  String get themeSystem => 'Жүйедегідей';

  @override
  String get settingsLanguage => 'Тіл';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageKazakh => 'Қазақша';

  @override
  String get commonCancel => 'Болдырмау';

  @override
  String get authLoginTitle => 'Кіру';

  @override
  String get authRegisterTitle => 'Тіркелу';

  @override
  String get authIdentifier => 'Email немесе телефон';

  @override
  String get authIdentifierHint => 'name@mail.kz немесе +7 701 123 45 67';

  @override
  String get authPassword => 'Құпиясөз';

  @override
  String get authPasswordRepeat => 'Құпиясөзді қайталаңыз';

  @override
  String get authFirstName => 'Аты';

  @override
  String get authLastName => 'Тегі';

  @override
  String get authSignIn => 'Кіру';

  @override
  String get authSignUp => 'Тіркелу';

  @override
  String get authNoAccount => 'Аккаунтыңыз жоқ па? Тіркеліңіз';

  @override
  String get authHaveAccount => 'Аккаунтыңыз бар ма? Кіріңіз';

  @override
  String get authShowPassword => 'Құпиясөзді көрсету';

  @override
  String get authHidePassword => 'Құпиясөзді жасыру';

  @override
  String get authErrorRequired => 'Өрісті толтырыңыз';

  @override
  String get authErrorIdentifierFormat =>
      'Email немесе телефонды +7 701 123 45 67 форматында енгізіңіз';

  @override
  String authErrorPasswordShort(int min) {
    return 'Кемінде $min таңба';
  }

  @override
  String get authErrorPasswordMismatch => 'Құпиясөздер сәйкес келмейді';

  @override
  String get authErrorInvalidCredentials =>
      'Email/телефон немесе құпиясөз қате';

  @override
  String get authErrorNoNetwork =>
      'Интернетке қосылым жоқ. Желіні тексеріп, қайталап көріңіз';

  @override
  String get authSessionExpired => 'Сессия мерзімі бітті. Қайта кіріңіз';

  @override
  String get authRegisterDemoNotice =>
      'Аккаунт құрылды (демо). Сервер жаңа пайдаланушыларды сақтамайды, сондықтан сіз тестілік аккаунтпен кірдіңіз';

  @override
  String authDemoHint(String email, String password) {
    return 'Демо кіру: $email / $password';
  }

  @override
  String get profileSignIn => 'Кіру немесе тіркелу';

  @override
  String get profileGuestHint => 'Тапсырыс беру және оны бақылау үшін';

  @override
  String get profileLogout => 'Шығу';

  @override
  String get profileLogoutConfirm => 'Аккаунттан шығасыз ба?';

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
  String get offlineBanner => 'Желі жоқ. Сақталған деректер көрсетілген';

  @override
  String offlineBannerUpdated(DateTime time) {
    final intl.DateFormat timeDateFormat = intl.DateFormat(
      'd MMM, HH:mm',
      localeName,
    );
    final String timeString = timeDateFormat.format(time);

    return 'Желі жоқ. Жаңартылды: $timeString';
  }

  @override
  String get errorNoNetwork => 'Интернетке қосылым жоқ';

  @override
  String get errorNotFound => 'Ештеңе табылмады';

  @override
  String get categorySmartphones => 'Смартфондар';

  @override
  String get categoryLaptops => 'Ноутбуктер';

  @override
  String get categoryTv => 'Теледидарлар';

  @override
  String get categoryAppliances => 'Тұрмыстық техника';

  @override
  String get categoryAudio => 'Аудиотехника';

  @override
  String get categoryAccessories => 'Аксессуарлар';

  @override
  String get catalogEmpty => 'Санаттар әзірге жоқ';

  @override
  String get catalogNoProducts => 'Бұл санатта әзірге тауар жоқ';

  @override
  String get stockIn => 'Қоймада бар';

  @override
  String stockLow(int count) {
    return '$count дана қалды';
  }

  @override
  String get stockOut => 'Қоймада жоқ';

  @override
  String get productDescription => 'Сипаттама';

  @override
  String get productSpecs => 'Сипаттамалары';

  @override
  String productPhoto(int index, int count) {
    return '$count суреттің $index-сі';
  }

  @override
  String get specBrand => 'Бренд';

  @override
  String get specSku => 'Артикул';

  @override
  String get specWeight => 'Салмағы';

  @override
  String get specDimensions => 'Өлшемдері';

  @override
  String get specWarranty => 'Кепілдік';

  @override
  String get specDiagonal => 'Диагональ';

  @override
  String get specResolution => 'Ажыратымдылық';

  @override
  String get specRefreshRate => 'Жаңарту жиілігі';

  @override
  String get specCapacity => 'Көлемі';

  @override
  String get specEnergyClass => 'Энергия тұтыну класы';

  @override
  String get specPower => 'Қуаты';

  @override
  String get specConnection => 'Қосылу';

  @override
  String get specBatteryLife => 'Батареядан жұмыс уақыты';

  @override
  String badgeOverflow(int max) {
    return '$max+';
  }

  @override
  String get cartSaveError => 'Себетті сақтау мүмкін болмады';

  @override
  String get cartAddToCart => 'Себетке';

  @override
  String get cartInCart => 'Себетте';

  @override
  String get cartMaxStock => 'Қоймада бұдан артық жоқ';

  @override
  String get cartEmpty => 'Себет бос';

  @override
  String get cartToCatalog => 'Каталогқа';

  @override
  String cartItemsCount(int count) {
    return 'Тауарлар, $count дана';
  }

  @override
  String get cartDiscount => 'Жеңілдік';

  @override
  String priceMinusTenge(int price) {
    final intl.NumberFormat priceNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String priceString = priceNumberFormat.format(price);

    return '−$priceString ₸';
  }

  @override
  String get cartTotal => 'Барлығы';

  @override
  String get cartCheckout => 'Тапсырыс беру';

  @override
  String get cartRemoveTitle => 'Тауарды жою керек пе?';

  @override
  String cartRemoveMessage(String title) {
    return '«$title» себеттен жойылады';
  }

  @override
  String get cartRemove => 'Жою';

  @override
  String get checkoutTitle => 'Тапсырысты рәсімдеу';

  @override
  String get checkoutDeliveryTitle => 'Алу тәсілі';

  @override
  String get deliveryCourier => 'Жеткізу';

  @override
  String get deliveryPickup => 'Өзі алып кету';

  @override
  String get checkoutAddress => 'Жеткізу мекенжайы';

  @override
  String get checkoutAddressHint => 'Қала, көше, үй, пәтер';

  @override
  String get checkoutAddressError => 'Мекенжайды толық көрсетіңіз';

  @override
  String get checkoutStoreError => 'Дүкенді таңдаңыз';

  @override
  String get checkoutNoStores => 'Өзі алып кетуге арналған дүкендер әзірге жоқ';

  @override
  String checkoutStoreSubtitle(String city, String hours) {
    return '$city · $hours';
  }

  @override
  String get checkoutPaymentTitle => 'Төлем тәсілі';

  @override
  String get paymentCard => 'Картамен онлайн';

  @override
  String get paymentQr => 'QR-код арқылы';

  @override
  String get paymentCash => 'Алған кезде';

  @override
  String get checkoutCashUnavailable => 'Алған кезде төлеу қазір қолжетімсіз';

  @override
  String get checkoutEmptyCart => 'Себетте тауар жоқ';

  @override
  String get checkoutConfirm => 'Тапсырысты растау';

  @override
  String get checkoutOffline =>
      'Тапсырысты тек интернетке қосылған кезде рәсімдеуге болады. Себет сақталды';

  @override
  String get checkoutSubmitOffline =>
      'Желі жоқ. Тапсырыс рәсімделмеді, қайталап көріңіз';

  @override
  String get checkoutSubmitError =>
      'Тапсырысты рәсімдеу мүмкін болмады. Қайталап көріңіз';

  @override
  String get orderSuccessTitle => 'Тапсырыс рәсімделді';

  @override
  String orderSuccessNumber(String id) {
    return 'Тапсырыс нөмірі: $id';
  }

  @override
  String get orderSuccessToOrders => 'Тапсырыстарға';

  @override
  String get cardTitle => 'Картамен төлеу';

  @override
  String get cardNumber => 'Карта нөмірі';

  @override
  String get cardExpiry => 'Жарамдылық мерзімі';

  @override
  String get cardExpiryHint => 'АА/ЖЖ';

  @override
  String get cardCvv => 'CVV';

  @override
  String cardPayAmount(String amount) {
    return '$amount төлеу';
  }

  @override
  String cardTestHint(String number) {
    return 'Демо: Лун алгоритмі бойынша дұрыс кез келген карта тапсырысты төлейді. $number картасы — банктің бас тартуы';
  }

  @override
  String get cardErrorRequired => 'Өрісті толтырыңыз';

  @override
  String get cardErrorNumber => 'Карта нөмірі қате';

  @override
  String get cardErrorExpiryFormat => 'Мерзімді АА/ЖЖ форматында енгізіңіз';

  @override
  String get cardErrorExpired => 'Картаның мерзімі өтіп кеткен';

  @override
  String get cardErrorCvv => 'CVV — картаның артындағы 3 цифр';

  @override
  String get paymentDeclined =>
      'Банк төлемнен бас тартты. Басқа картаны қолданып көріңіз';

  @override
  String get paymentOffline => 'Желі жоқ. Төлем өтпеді, қайталап көріңіз';

  @override
  String get paymentError => 'Төлемді өткізу мүмкін болмады. Қайталап көріңіз';

  @override
  String get cardNumberHint => '0000 0000 0000 0000';

  @override
  String get qrTitle => 'QR арқылы төлеу';

  @override
  String get qrScanHint => 'Кодты банк қосымшасында сканерлеңіз';

  @override
  String qrTimeLeft(String time) {
    return 'Код тағы $time жарамды';
  }

  @override
  String get qrWaiting => 'Банктің растауын күтеміз…';

  @override
  String qrDemoHint(int seconds) {
    return 'Демо: «банк» тапсырысты $seconds с кейін өзі төлейді';
  }

  @override
  String get qrExpired => 'Төлеу уақыты өтіп кетті';

  @override
  String qrSemantics(String id) {
    return '$id тапсырысын төлеуге арналған QR-код';
  }

  @override
  String get ordersEmpty => 'Сізде әзірге тапсырыс жоқ';

  @override
  String orderNumber(String id) {
    return '№$id тапсырыс';
  }

  @override
  String orderCreatedAt(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMM y, HH:mm',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Рәсімделді: $dateString';
  }

  @override
  String get paymentStatusPending => 'Төлемді күтуде';

  @override
  String get paymentStatusPaid => 'Төленді';

  @override
  String get paymentStatusFailed => 'Төлем өтпеді';

  @override
  String get paymentStatusExpired => 'Төлеу уақыты өтті';

  @override
  String get paymentStatusOnDelivery => 'Алған кезде төлеу';

  @override
  String get orderStatusCancelled => 'Бас тартылды';

  @override
  String get orderDelivered => 'Тапсырыс табысталды';

  @override
  String orderShipmentsDelivered(int delivered, int total) {
    return '$total жөнелтімнің $delivered табысталды';
  }

  @override
  String get shipmentStatusAccepted => 'Қабылданды';

  @override
  String get shipmentStatusProcessed => 'Өңделді';

  @override
  String get shipmentStatusAssembled => 'Жиналды';

  @override
  String get shipmentStatusHandedToCourier => 'Курьерге берілді';

  @override
  String get shipmentStatusAtSortingCenter => 'Сұрыптау орталығына берілді';

  @override
  String get shipmentStatusOutForDelivery => 'Сатып алушыға жолда';

  @override
  String get shipmentStatusAwaitingCustomer => 'Сатып алушыны күтуде';

  @override
  String get shipmentStatusDelivered => 'Табысталды';

  @override
  String shipmentAcceptedInfo(String number, DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMM y',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '№$number тапсырыс, $dateString';
  }

  @override
  String get shipmentProcessedInfo => 'Дүкен растады';

  @override
  String get shipmentAssembledInfo => 'Қоймада жиналды';

  @override
  String shipmentCourierInfo(String service) {
    return 'Курьерлік қызмет: $service';
  }

  @override
  String shipmentSortingCenterInfo(String name, String city) {
    return '$name, $city қ.';
  }

  @override
  String shipmentExpectedDateInfo(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMMM',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Күтілетін жеткізу күні: $dateString';
  }

  @override
  String get shipmentPickupCode => 'Алу коды';

  @override
  String shipmentPickupAddress(String address) {
    return 'Беру пункті: $address';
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

    return 'Жеткізу уақыты: $fromString–$toString';
  }

  @override
  String shipmentDeliveredInfo(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat(
      'd MMM y, HH:mm',
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return 'Табысталды: $dateString';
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
  String get shipmentStepDone => 'өтті';

  @override
  String get shipmentStepCurrent => 'ағымдағы мәртебе';

  @override
  String get shipmentStepUpcoming => 'алда';

  @override
  String get orderPay => 'Тапсырысты төлеу';

  @override
  String orderPaymentMethodInfo(String method) {
    return 'Төлем: $method';
  }

  @override
  String orderPickupAt(String address) {
    return 'Өзі алып кету: $address';
  }

  @override
  String orderDeliveryTo(String address) {
    return 'Жеткізу: $address';
  }

  @override
  String shipmentTitle(String number) {
    return '$number жөнелтім';
  }

  @override
  String shipmentDc(String city) {
    return '$city ТО';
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
  String get homePopular => 'Танымал';

  @override
  String get homeEmpty => 'Әзірге мұнда бос';

  @override
  String homeBannerLabel(int index, int count) {
    return '$count акцияның $index-сі';
  }

  @override
  String get notificationsTitle => 'Хабарландырулар';

  @override
  String get notificationsEmpty => 'Әзірге хабарландыру жоқ';

  @override
  String get notificationsUnread => 'Оқылмаған';

  @override
  String get notificationsMarkReadFailed =>
      'Хабарландыруды оқылды деп белгілеу мүмкін болмады. Байланысты тексеріңіз';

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
    return '№$orderId тапсырыс рәсімделді';
  }

  @override
  String get notificationOrderCreatedBody =>
      'Мәртебесін «Тапсырыстар» бөлімінен қадағалаңыз';

  @override
  String notificationPaymentSucceededTitle(String orderId) {
    return '№$orderId тапсырыс төленді';
  }

  @override
  String get notificationPaymentSucceededBody =>
      'Рақмет! Тапсырысты жинай бастадық';

  @override
  String notificationPaymentFailedTitle(String orderId) {
    return '№$orderId тапсырыс бойынша төлем өтпеді';
  }

  @override
  String get notificationPaymentFailedBody =>
      'Тапсырыс бетінде қайта төлеп көріңіз';

  @override
  String notificationShipmentStatusTitle(String shipment, String status) {
    return '$shipment жөнелтілімі: $status';
  }

  @override
  String notificationShipmentUpdatedTitle(String shipment) {
    return '$shipment жөнелтілімі жаңартылды';
  }

  @override
  String get notificationShipmentStatusBody => 'Толығырақ — тапсырыс бетінде';

  @override
  String get notificationPromoTitle => 'Жаңа акция';

  @override
  String get notificationPromoBody => 'Кіріп көріңіз — жеңілдіктер күтіп тұр';
}
