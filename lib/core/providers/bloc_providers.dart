import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/bloc/country/country_bloc.dart';
import '../../presentation/bloc/exchange_rate/exchange_rate_bloc.dart';
import '../../presentation/bloc/payment_account/payment_account_bloc.dart';
import '../../presentation/bloc/payment_method/payment_method_bloc.dart';
import '../../presentation/bloc/quote/quote_bloc.dart';
import '../../presentation/bloc/receive_method/receive_method_bloc.dart';
import '../../presentation/bloc/transfer/transfer_bloc.dart';
import '../../presentation/bloc/transfer_action/transfer_action_bloc.dart';
import '../../presentation/pages/auth/auth/auth_bloc.dart';
import '../../presentation/pages/auth/auth/auth_event.dart';

List<BlocProvider> getBlocProviders() {
  return [
    BlocProvider(
      create: (context) => AuthBloc()..add(const AuthCheckRequested()),
    ),
    BlocProvider(create: (context) => ExchangeRateBloc()),
    BlocProvider(create: (context) => TransferBloc()),
    BlocProvider(create: (context) => CountryBloc()),
    BlocProvider(create: (context) => PaymentAccountBloc()),
    BlocProvider(create: (context) => PaymentMethodBloc()),
    BlocProvider(create: (context) => ReceiveMethodBloc()),
    BlocProvider(create: (context) => QuoteBloc()),
    BlocProvider(create: (context) => TransferActionBloc()),
  ];
}
