enum TransactionStatus { completed, pending, failed, cancelled }

class Transaction {
  final String id;
  final String recipientName;
  final String recipientCountry;
  final String recipientFlag;
  final double sendAmount;
  final String sendCurrency;
  final double receiveAmount;
  final String receiveCurrency;
  final DateTime date;
  final TransactionStatus status;
  final String paymentMethod;
  final String receivingMethod;

  Transaction({
    required this.id,
    required this.recipientName,
    required this.recipientCountry,
    required this.recipientFlag,
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveAmount,
    required this.receiveCurrency,
    required this.date,
    required this.status,
    required this.paymentMethod,
    required this.receivingMethod,
  });
}

class TransactionsData {
  static final List<Transaction> transactions = [
    Transaction(
      id: 'RTF1729840123456',
      recipientName: 'Jean Kouadio',
      recipientCountry: 'Côte d\'Ivoire',
      recipientFlag: '🇨🇮',
      sendAmount: 50000,
      sendCurrency: 'RUB',
      receiveAmount: 342500,
      receiveCurrency: 'XOF',
      date: DateTime.now().subtract(const Duration(hours: 2)),
      status: TransactionStatus.completed,
      paymentMethod: 'Sberbank',
      receivingMethod: 'Orange Money',
    ),
    Transaction(
      id: 'RTF1729839123456',
      recipientName: 'Marie Diallo',
      recipientCountry: 'Sénégal',
      recipientFlag: '🇸🇳',
      sendAmount: 30000,
      sendCurrency: 'RUB',
      receiveAmount: 205500,
      receiveCurrency: 'XOF',
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: TransactionStatus.pending,
      paymentMethod: 'T-Bank',
      receivingMethod: 'Wave',
    ),
    Transaction(
      id: 'RTF1729838123456',
      recipientName: 'Paul Nkomo',
      recipientCountry: 'Cameroun',
      recipientFlag: '🇨🇲',
      sendAmount: 75000,
      sendCurrency: 'RUB',
      receiveAmount: 513750,
      receiveCurrency: 'XAF',
      date: DateTime.now().subtract(const Duration(days: 3)),
      status: TransactionStatus.completed,
      paymentMethod: 'VTB Bank',
      receivingMethod: 'MTN MoMo',
    ),
    Transaction(
      id: 'RTF1729837123456',
      recipientName: 'Fatou Sow',
      recipientCountry: 'Sénégal',
      recipientFlag: '🇸🇳',
      sendAmount: 25000,
      sendCurrency: 'RUB',
      receiveAmount: 171250,
      receiveCurrency: 'XOF',
      date: DateTime.now().subtract(const Duration(days: 5)),
      status: TransactionStatus.failed,
      paymentMethod: 'Carte MIR',
      receivingMethod: 'Orange Money',
    ),
    Transaction(
      id: 'RTF1729836123456',
      recipientName: 'Ahmed Traoré',
      recipientCountry: 'Mali',
      recipientFlag: '🇲🇱',
      sendAmount: 40000,
      sendCurrency: 'RUB',
      receiveAmount: 274000,
      receiveCurrency: 'XOF',
      date: DateTime.now().subtract(const Duration(days: 7)),
      status: TransactionStatus.completed,
      paymentMethod: 'Alfa-Bank',
      receivingMethod: 'Moov Money',
    ),
  ];
}
