// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'RubiTransfer';

  @override
  String get hello => 'Здравствуйте,';

  @override
  String get profile => 'Профиль';

  @override
  String get editProfile => 'Редактировать профиль';

  @override
  String get exchangeRates => 'Обменные курсы';

  @override
  String get rates => 'Курсы';

  @override
  String get transfer => 'Перевести';

  @override
  String get updated => 'Обновлено';

  @override
  String get recentTransactions => 'Последние транзакции';

  @override
  String get seeAll => 'Показать все';

  @override
  String get account => 'АККАУНТ';

  @override
  String get personalInformation => 'Личная информация';

  @override
  String get manageYourData => 'Управление данными';

  @override
  String get security => 'Безопасность';

  @override
  String get passwordAndSecurity => 'Пароль и безопасность';

  @override
  String get paymentMethods => 'Способы оплаты';

  @override
  String get cardsAndAccounts => 'Карты и счета';

  @override
  String get preferences => 'НАСТРОЙКИ';

  @override
  String get notifications => 'Уведомления';

  @override
  String get customizeAlerts => 'Настроить оповещения';

  @override
  String get appearance => 'Оформление';

  @override
  String get light => 'Светлая';

  @override
  String get dark => 'Темная';

  @override
  String get automatic => 'Автоматически';

  @override
  String get chooseTheme => 'Выберите тему';

  @override
  String get themeChangesAppliedImmediately =>
      'Изменения темы применяются немедленно.';

  @override
  String get lightThemeDescription => 'Светлая тема для использования днем';

  @override
  String get darkThemeDescription => 'Темная тема для снижения усталости глаз';

  @override
  String get automaticThemeDescription =>
      'Следует настройкам вашего устройства и меняется в зависимости от времени суток';

  @override
  String get language => 'Язык';

  @override
  String get currency => 'Валюта';

  @override
  String get support => 'ПОДДЕРЖКА';

  @override
  String get helpCenter => 'Центр помощи';

  @override
  String get faqAndSupport => 'FAQ и поддержка';

  @override
  String get supportMenu => 'Поддержка';

  @override
  String get contactUs => 'Свяжитесь с нами';

  @override
  String get about => 'О приложении';

  @override
  String get version => 'Версия 1.0.0';

  @override
  String get logout => 'Выйти';

  @override
  String get logoutTitle => 'Выход';

  @override
  String get logoutConfirmation => 'Вы действительно хотите выйти?';

  @override
  String get cancel => 'Отмена';

  @override
  String get disconnect => 'Выйти';

  @override
  String get logoutSuccess => 'Выход выполнен успешно';

  @override
  String comingSoon(String feature) {
    return '$feature • Скоро появится';
  }

  @override
  String get chooseLanguage => 'Выберите язык';

  @override
  String get languageAppliedImmediately =>
      'Язык будет применен немедленно ко всему приложению';

  @override
  String get french => 'Français';

  @override
  String get russian => 'Русский';

  @override
  String get english => 'English';

  @override
  String get frenchSubtitle => 'Французский';

  @override
  String get russianSubtitle => 'Русский';

  @override
  String get englishSubtitle => 'Английский';

  @override
  String get transactionDetails => 'Детали транзакции';

  @override
  String get statusCompleted => 'Завершена';

  @override
  String get statusPending => 'В процессе';

  @override
  String get statusFailed => 'Не удалась';

  @override
  String get statusCancelled => 'Отменена';

  @override
  String get youSent => 'Вы отправили';

  @override
  String get received => 'Получено';

  @override
  String get information => 'Информация';

  @override
  String get transactionId => 'ID транзакции';

  @override
  String get recipient => 'Получатель';

  @override
  String get country => 'Страна';

  @override
  String get status => 'Статус';

  @override
  String get sendingMethod => 'Способ отправки';

  @override
  String get receivingMethod => 'Способ получения';

  @override
  String get receipt => 'Квитанция';

  @override
  String get share => 'Поделиться';

  @override
  String get receiptDownloaded => 'Квитанция загружена';

  @override
  String get shared => 'Отправлено';

  @override
  String get viewDetails => 'Подробнее';

  @override
  String get transactionHistory => 'История транзакций';

  @override
  String get allTransactions => 'Все';

  @override
  String get completedTransactions => 'Завершённые';

  @override
  String get pendingTransactions => 'В процессе';

  @override
  String get failedTransactions => 'Неудачные';

  @override
  String get noTransactions => 'Нет транзакций';

  @override
  String get noTransactionsYet => 'Ваши транзакции появятся здесь';

  @override
  String noFilteredTransactions(String filter) {
    return 'Нет транзакций $filter';
  }

  @override
  String get fromLabel => 'От';

  @override
  String get toLabel => 'К';

  @override
  String get sendMoneyTitle => 'Отправить деньги';

  @override
  String get youSend => 'Вы отправляете';

  @override
  String get recipientReceives => 'Получатель получает';

  @override
  String get enterAmount => 'Введите сумму';

  @override
  String get minimumAmount => 'Минимум 1 000 RUB';

  @override
  String get maximumAmount => 'Максимум 600 000 RUB';

  @override
  String get amountToSend => 'Сумма для отправки';

  @override
  String get transferFees => 'Комиссия за перевод';

  @override
  String get totalToPay => 'Итого к оплате';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get exchangeRateGuaranteed => 'Курс обмена гарантирован на 15 минут';

  @override
  String get recipientDetailsTitle => 'Детали получателя';

  @override
  String get selectCountryError => 'Пожалуйста, выберите страну';

  @override
  String get selectMethodError => 'Пожалуйста, выберите метод';

  @override
  String get continueToPayment => 'Продолжить к оплате';

  @override
  String get amountToSendLabel => 'Сумма для отправки';

  @override
  String toCurrency(String currency) {
    return 'к $currency';
  }

  @override
  String get destinationCountry => 'Страна назначения';

  @override
  String get selectCountry => 'Выберите страну';

  @override
  String availableMethods(int count) {
    return '$count доступных методов';
  }

  @override
  String get recipientNameLabel => 'Имя получателя';

  @override
  String get nameHint => 'Имя & Фамилия';

  @override
  String get nameExample => 'Иван Иванов';

  @override
  String get nameRequired => 'Обязательно';

  @override
  String get phoneNumberLabel => 'Номер телефона';

  @override
  String get phoneHint => 'Номер';

  @override
  String get phoneRequired => 'Номер телефона обязателен';

  @override
  String phoneInvalid(int current, int expected) {
    return 'Неверный номер ($current/$expected)';
  }

  @override
  String get receiveMethodLabel => 'Способ получения';

  @override
  String get selectCountryTitle => 'Выберите страну';

  @override
  String get searchHint => 'Поиск страны...';

  @override
  String get bceaoZone => 'Зона BCEAO (XOF)';

  @override
  String get russia => 'Россия (RUB)';

  @override
  String get beacZone => 'Зона BEAC (XAF)';

  @override
  String availableCountries(int count) {
    return '$count доступных стран';
  }

  @override
  String get noCountryFound => 'Страна не найдена';

  @override
  String get tryAnotherSearch => 'Попробуйте другой поиск';

  @override
  String methodsCount(int count) {
    return '$count методов';
  }

  @override
  String get paymentMethodTitle => 'Способ оплаты';

  @override
  String get amountToPayLabel => 'Сумма к оплате';

  @override
  String get sendingCountry => 'Страна отправки';

  @override
  String get selectSendingCountry => 'Выберите страну';

  @override
  String availablePaymentMethods(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# способа доступно',
      one: '# способ доступен',
      zero: '0 способ доступен',
    );
    return '$_temp0';
  }

  @override
  String get choosePaymentMethod => 'Выберите предпочитаемый способ оплаты';

  @override
  String get availablePaymentMethodsTitle => 'Доступные способы оплаты';

  @override
  String get bankTransfers => 'Банковские переводы';

  @override
  String get cardPayments => 'Оплата картой';

  @override
  String get mobileMoney => 'Мобильные деньги';

  @override
  String get selectSendingCountryPrompt => 'Выберите страну';

  @override
  String get selectSendingCountryMessage =>
      'Пожалуйста, выберите страну отправки, чтобы увидеть доступные способы оплаты';

  @override
  String get chooseSendingCountryButton => 'Выбрать страну';

  @override
  String get confirmPayment => 'Подтвердить оплату';

  @override
  String get selectPaymentMethodError => 'Пожалуйста, выберите способ оплаты';

  @override
  String paymentLimit(int min, int max, String currency) {
    return 'Лимит: $min-${max}K $currency';
  }
}
