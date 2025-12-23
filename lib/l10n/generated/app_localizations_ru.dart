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
  String get personalInformation => 'Личные данные';

  @override
  String get manageYourData => 'Управление вашими данными';

  @override
  String get security => 'Безопасность';

  @override
  String get passwordAndSecurity => 'Пароль и безопасность';

  @override
  String get paymentMethods => 'Способ оплаты';

  @override
  String get cardsAndAccounts => 'Карты и счета';

  @override
  String get preferences => 'Предпочтения';

  @override
  String get notifications => 'Уведомления';

  @override
  String get customizeAlerts => 'Настроить оповещения';

  @override
  String get appearance => 'Внешний вид';

  @override
  String get light => 'Светлый';

  @override
  String get dark => 'Тёмный';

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
  String get support => 'Поддержка';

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
  String get logoutSuccess => 'Вы успешно вышли';

  @override
  String comingSoon(String feature) {
    return '$feature • Скоро будет';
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
  String get transactionId => 'ID';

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
  String get receiptDownloaded => 'Квитанция скачана!';

  @override
  String get shared => 'Транзакция отправлена!';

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
  String get exchangeRateGuaranteed => 'Курс обмена гарантирован';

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
    return 'Неверный номер телефона';
  }

  @override
  String get receiveMethodLabel => 'Способ получения';

  @override
  String get selectCountryTitle => 'Выберите страну';

  @override
  String get searchHint => 'Поиск страны, кода или валюты...';

  @override
  String get bceaoZone => 'Зона BCEAO (XOF)';

  @override
  String get russia => 'Россия';

  @override
  String get beacZone => 'Зона BEAC (XAF)';

  @override
  String availableCountries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доступно $count стран',
      many: 'Доступно $count стран',
      few: 'Доступно $count страны',
      one: 'Доступна 1 страна',
      zero: 'Нет доступных стран',
    );
    return '$_temp0';
  }

  @override
  String get noCountryFound => 'Страна не найдена';

  @override
  String get tryAnotherSearch => 'Попробуйте другой запрос';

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

  @override
  String get statusUnknown => 'Неизвестно';

  @override
  String get fees => 'Комиссия';

  @override
  String get processedAt => 'Обработано';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get whatsappDefaultMessage =>
      'Здравствуйте, мне нужна помощь с моим аккаунтом RubbiTransfer.';

  @override
  String get whatsappNotInstalled =>
      'WhatsApp не установлен на вашем устройстве';

  @override
  String get errorOpeningWhatsapp => 'Не удалось открыть WhatsApp';

  @override
  String get errorOpeningEmail =>
      'Не удалось открыть приложение электронной почты';

  @override
  String get errorOpeningPhone => 'Не удалось открыть приложение телефона';

  @override
  String get supportEmailSubject => 'Поддержка RubbiTransfer - Запрос помощи';

  @override
  String get email => 'Электронная почта';

  @override
  String get phone => 'Телефон';

  @override
  String get accountInformation => 'Информация об аккаунте';

  @override
  String get edit => 'Редактировать';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get fullName => 'Полное имя';

  @override
  String get fullNameRequired => 'Требуется полное имя';

  @override
  String get fullNameTooShort => 'Имя должно содержать минимум 2 символа';

  @override
  String get accountStatistics => 'Статистика аккаунта';

  @override
  String get memberSince => 'На платформе с';

  @override
  String get verified => 'Подтверждён';

  @override
  String get pending => 'На проверке';

  @override
  String get profileUpdatedSuccess => 'Профиль успешно обновлён';

  @override
  String get changePassword => 'Изменить пароль';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get password => 'Пароль';

  @override
  String get updatePassword => 'Обновить пароль';

  @override
  String get passwordChangedSuccess => 'Пароль успешно изменен';

  @override
  String get securityOptions => 'Параметры безопасности';

  @override
  String get biometricAuth => 'Биометрическая аутентификация';

  @override
  String get biometricAuthDescription =>
      'Использовать отпечаток пальца или Face ID';

  @override
  String get activeSessions => 'Активные сеансы';

  @override
  String get manageDevices => 'Управление подключенными устройствами';

  @override
  String get securityTips => 'Советы по безопасности';

  @override
  String get securityTip1 =>
      'Используйте надежный пароль из минимум 8 символов';

  @override
  String get securityTip2 => 'Никогда не делитесь своим паролем ни с кем';

  @override
  String get securityTip3 => 'Регулярно меняйте свой пароль';

  @override
  String get needHelp => 'Нужна помощь?';

  @override
  String get weAreHereToHelp => 'Мы здесь, чтобы помочь вам';

  @override
  String get contactSupport =>
      'Обратитесь в нашу поддержку за персональной помощью';

  @override
  String get instantResponse => 'Мгновенный ответ';

  @override
  String get frequentlyAskedQuestions => 'Часто задаваемые вопросы';

  @override
  String get guides => 'Руководства';

  @override
  String get howToSendMoney => 'Как отправить деньги';

  @override
  String get howToSendMoneyDescription => 'Пошаговое руководство';

  @override
  String get accountVerification => 'Верификация аккаунта';

  @override
  String get accountVerificationDescription => 'Как подтвердить вашу личность';

  @override
  String get paymentMethodsGuide => 'Способы оплаты';

  @override
  String get paymentMethodsGuideDescription =>
      'Добавление и управление способами оплаты';

  @override
  String get termsAndConditions => 'Условия использования';

  @override
  String get readOurTerms => 'Прочитать наши условия';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get howWeProtectYourData => 'Как мы защищаем ваши данные';

  @override
  String get website => 'Веб-сайт';

  @override
  String get faqQuestion1 => 'Как создать аккаунт?';

  @override
  String get faqAnswer1 =>
      'Чтобы создать аккаунт, нажмите \'Зарегистрироваться\' на главной странице, введите вашу личную информацию, email и создайте надежный пароль. Вы получите письмо с подтверждением.';

  @override
  String get faqQuestion2 => 'Сколько времени занимает перевод?';

  @override
  String get faqAnswer2 =>
      'Переводы обычно выполняются за несколько минут. В некоторых случаях это может занять до 24 часов в зависимости от направления и способа оплаты.';

  @override
  String get faqQuestion3 => 'Какие комиссии за перевод?';

  @override
  String get faqAnswer3 =>
      'Комиссии варьируются в зависимости от отправляемой суммы, направления и способа оплаты. Вы можете увидеть точную комиссию перед подтверждением перевода.';

  @override
  String get faqQuestion4 => 'Как отследить мой перевод?';

  @override
  String get faqAnswer4 =>
      'Перейдите в \'Мои переводы\', выберите перевод, который хотите отследить. Вы увидите статус в реальном времени и подробную историю.';

  @override
  String get faqQuestion5 => 'Что делать, если мой перевод не удался?';

  @override
  String get faqAnswer5 =>
      'Если ваш перевод не удался, деньги будут автоматически возвращены на ваш счет в течение 24-48 часов. Свяжитесь с нашей поддержкой, если у вас есть вопросы.';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get joinRubiTransfer =>
      'Присоединяйтесь к RubiTransfer — отправляйте деньги быстро и безопасно';

  @override
  String get veryWeak => 'Очень слабый';

  @override
  String get weak => 'Слабый';

  @override
  String get medium => 'Средний';

  @override
  String get good => 'Хороший';

  @override
  String get strong => 'Сильный';

  @override
  String get acceptTerms => 'Я принимаю общие условия';

  @override
  String get iAcceptThe => 'Я принимаю';

  @override
  String get termsOfUse => 'условия использования';

  @override
  String get andThe => 'и';

  @override
  String get createMyAccount => 'Создать аккаунт';

  @override
  String get alreadyHaveAccount => 'Уже есть аккаунт?';

  @override
  String get registrationSuccess => 'Регистрация успешна!';

  @override
  String get registrationSuccessMessage =>
      'Ваш аккаунт успешно создан. Теперь вы можете войти.';

  @override
  String get phoneScreenTitleLogin => 'Вход';

  @override
  String get phoneScreenTitleVerify => 'Подтверждение';

  @override
  String get phoneScreenSubtitlePhone => 'Введите номер телефона';

  @override
  String phoneScreenSubtitleOtp(Object dialCode, Object phone) {
    return 'Введите код, отправленный на $dialCode $phone';
  }

  @override
  String get phoneScreenDetectingCountry => 'Определение страны...';

  @override
  String phoneScreenCountryDetected(Object countryName) {
    return 'Страна определена: $countryName';
  }

  @override
  String phoneScreenFormatHint(Object length, Object pattern) {
    return 'Формат: $pattern ($length цифр)';
  }

  @override
  String phoneScreenValidPrefixes(Object prefixes) {
    return 'Допустимые префиксы: $prefixes';
  }

  @override
  String phoneScreenResendIn(Object seconds) {
    return 'Отправить код повторно через $secondsс';
  }

  @override
  String get phoneScreenResendCode => 'Отправить код повторно';

  @override
  String get phoneScreenContinueButton => 'Продолжить';

  @override
  String get phoneScreenVerifyButton => 'Подтвердить';

  @override
  String phoneScreenDevCode(Object code) {
    return 'КОД ДЛЯ РАЗРАБОТЧИКОВ: $code';
  }

  @override
  String get bottomNavHome => 'Главная';

  @override
  String get bottomNavHistory => 'История';

  @override
  String get bottomNavSend => 'Отправить';

  @override
  String get bottomNavProfile => 'Профиль';

  @override
  String get splashAppName => 'RubiPAY';

  @override
  String get splashTagline => 'Из России в Африку';

  @override
  String get splashLoading => 'Загрузка...';

  @override
  String splashVersion(Object version) {
    return 'Версия $version';
  }

  @override
  String get estimatedTime => 'Примерное время';

  @override
  String get legal => 'Юридическая информация';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get contact => 'Контакты';

  @override
  String get allRightsReserved => 'Все права защищены';

  @override
  String get manageAccountInfo => 'Управление данными аккаунта';

  @override
  String get save => 'Сохранить';

  @override
  String get faq => 'Часто задаваемые вопросы';

  @override
  String get frequentQuestions => 'Часто задаваемые вопросы';

  @override
  String get findAnswersQuickly => 'Быстрые ответы на популярные вопросы';

  @override
  String get faqCreateAccount => 'Как создать аккаунт?';

  @override
  String get faqSendMoney => 'Как отправить деньги?';

  @override
  String get faqFees => 'Какие комиссии?';

  @override
  String get faqTransferTime => 'Сколько идёт перевод?';

  @override
  String get faqWithdraw => 'Как вывести полученные деньги?';

  @override
  String get faqSecurity => 'Безопасен ли мой аккаунт?';

  @override
  String get faqSupport => 'Как связаться с поддержкой?';

  @override
  String get faqVerificationDocs => 'Какие документы нужны для верификации?';

  @override
  String get needMoreHelp => 'Нужна дополнительная помощь?';

  @override
  String quoteValidUntil(Object time) {
    return 'Котировка действительна до $time';
  }

  @override
  String get sendFromCountry => 'Страна отправки';

  @override
  String get sendToCountry => 'Страна получения';

  @override
  String get allCountries => 'Все страны';

  @override
  String get loadingCountries => 'Загрузка стран...';

  @override
  String get error => 'Ошибка';

  @override
  String get retry => 'Повторить';

  @override
  String get amountToPay => 'Сумма к оплате';

  @override
  String get paymentMethod => 'Способ оплаты';

  @override
  String get noPaymentMethodAvailable => 'Нет доступных способов';

  @override
  String get loadingPaymentMethods => 'Загрузка способов оплаты...';

  @override
  String get pleaseSelectPaymentMethod => 'Выберите способ оплаты';

  @override
  String get paymentAccountUnavailable => 'Счёт для оплаты недоступен';

  @override
  String get confirmTransfer => 'Подтвердить перевод';

  @override
  String get totalAmountToPay => 'Итого к оплате';

  @override
  String get accountToCredit => 'Счёт для зачисления';

  @override
  String get transferDetails => 'Детали перевода';

  @override
  String get amountSent => 'Сумма отправки';

  @override
  String get amountReceived => 'Сумма к получению';

  @override
  String get total => 'Всего';

  @override
  String get payment => 'Оплата';

  @override
  String get reception => 'Получение';

  @override
  String get accountNumber => 'Номер счёта';

  @override
  String get accountHolder => 'Владелец счёта';

  @override
  String get bankOrService => 'Банк / Сервис';

  @override
  String get iHaveMadePayment => 'Я совершил(а) оплату';

  @override
  String get confirmAfterTransfer => 'Подтвердите после выполнения перевода';

  @override
  String get important => 'Важно';

  @override
  String get makePaymentToAccount =>
      'Произведите платёж на указанный выше счёт.';

  @override
  String get timeRemaining => 'Осталось времени';

  @override
  String get transferExpired => 'Перевод просрочен';

  @override
  String get transferExpiredMessage => 'Время в 15 минут для оплаты истекло.';

  @override
  String get transferAutoCancelled => 'Этот перевод был автоматически отменён.';

  @override
  String get retryTransfer => 'Создать новый перевод';

  @override
  String get quitConfirmation => 'Покинуть подтверждение?';

  @override
  String get transferSavedPending => 'Ваш перевод сохранён и ожидает оплаты.';

  @override
  String stillHaveTime(Object time) {
    return 'У вас ещё есть $time на оплату.';
  }

  @override
  String get transferId => 'ID';

  @override
  String get stay => 'Остаться';

  @override
  String get leave => 'Выйти';

  @override
  String get pleaseAcceptTerms => 'Пожалуйста, примите условия';

  @override
  String get pleaseConfirmPayment =>
      'Пожалуйста, подтвердите, что вы совершили платёж';

  @override
  String copied(Object value) {
    return '$value скопировано';
  }

  @override
  String get transferSuccess => 'Перевод выполнен!';

  @override
  String get moneyOnTheWay => 'Ваши деньги уже в пути';

  @override
  String get details => 'Детали';

  @override
  String get success => 'Успешно';

  @override
  String get idCopied => 'ID скопирован';

  @override
  String get sent => 'Отправлено';

  @override
  String get backToHome => 'На главную';

  @override
  String get statusAwaitingPayment => 'Ожидает оплаты';

  @override
  String get statusProcessing => 'В обработке';

  @override
  String get country_CI => 'Кот-д’Ивуар';

  @override
  String get country_SN => 'Сенегал';

  @override
  String get country_CM => 'Камерун';

  @override
  String get country_ML => 'Мали';

  @override
  String get country_BF => 'Буркина-Фасо';

  @override
  String get country_NE => 'Нигер';

  @override
  String get country_TG => 'Того';

  @override
  String get country_BJ => 'Бенин';

  @override
  String get country_GN => 'Гвинея';

  @override
  String get country_GA => 'Габон';

  @override
  String get country_CG => 'Конго';

  @override
  String get country_TD => 'Чад';

  @override
  String get country_CF => 'ЦАР';

  @override
  String get country_GQ => 'Экваториальная Гвинея';

  @override
  String get country_GW => 'Гвинея-Бисау';

  @override
  String get country_RU => 'Россия';
}
