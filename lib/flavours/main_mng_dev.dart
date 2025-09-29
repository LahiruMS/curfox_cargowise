import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "MNG Dev",
    appLogo: "curfox_logo_neww",
    child: MyApp(),
  );

  mainCommon(tenant: 'mng', apiUrl: ApiConfig.baseUrlQA, envTenantPrefix: 'MNG_DEV');
  runApp(configuredApp);
}
