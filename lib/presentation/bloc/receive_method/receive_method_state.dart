part of 'receive_method_bloc.dart';

abstract class ReceiveMethodState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReceiveMethodInitial extends ReceiveMethodState {}

class ReceiveMethodLoading extends ReceiveMethodState {
  final String? message;
  ReceiveMethodLoading({this.message});

  @override
  List<Object?> get props => [message];
}

class ReceiveMethodLoaded extends ReceiveMethodState {
  final List<PaymentMethod> methods;

  ReceiveMethodLoaded({required this.methods});

  @override
  List<Object?> get props => [methods];

  List<PaymentMethod> get receiveMethods =>
      methods.where((m) => m.canBeUsedForReceiving).toList();
}

class ReceiveMethodError extends ReceiveMethodState {
  final String message;

  ReceiveMethodError({required this.message});

  @override
  List<Object?> get props => [message];
}
