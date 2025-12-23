import '../../data/models/api_models.dart';
import '../../data/models/payment_models.dart';

class PaymentMethodScreenArgs {
  final TransferQuoteResponse quote;
  final Country country;
  final String recipientName;
  final String recipientPhone;
  final PaymentMethod receiveMethod;

  PaymentMethodScreenArgs({
    required this.quote,
    required this.country,
    required this.recipientName,
    required this.recipientPhone,
    required this.receiveMethod,
  });
}
