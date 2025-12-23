part of 'receive_method_bloc.dart';

abstract class ReceiveMethodEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReceiveMethodLoad extends ReceiveMethodEvent {
  final String countryCode;
  final bool activeOnly;

  ReceiveMethodLoad({required this.countryCode, required this.activeOnly});

  @override
  List<Object?> get props => [countryCode];
}
