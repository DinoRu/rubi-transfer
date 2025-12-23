part of 'quote_bloc.dart';

abstract class QuoteEvent extends Equatable {
  const QuoteEvent();

  @override
  List<Object?> get props => [];
}

class QuoteGet extends QuoteEvent {
  final double sendAmount;
  final String sendCurrency;
  final String receiveCurrency;

  const QuoteGet({
    required this.sendAmount,
    required this.sendCurrency,
    required this.receiveCurrency,
  });

  @override
  List<Object?> get props => [sendAmount, sendCurrency, receiveCurrency];
}
