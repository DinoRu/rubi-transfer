import 'package:flutter/material.dart';
import 'package:rubipay/bootstrap.dart';

import 'app.dart';
import 'core/theme/theme_preference_service.dart';

void main() async {
  await bootstrap();
  runApp(
    MyApp(themePreferencesService: await ThemePreferencesService.getInstance()),
  );
}
