import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Demo Int",
    appLogo: "curfox_logo_neww",
    child: MyApp(),
  );

  mainCommon(tenant: 'demo_international', apiUrl: ApiConfig.baseUrlProdInt, envTenantPrefix: 'DEMOINTERNATIONAL');
  runApp(configuredApp);
}
