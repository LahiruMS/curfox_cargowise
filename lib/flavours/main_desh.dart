import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  print("🚀 Starting Desh tenant app");
  print("🌐 API URL: ${ApiConfig.baseUrlQA}");
  print("🏢 Tenant: desh");
  
  Widget configuredApp = AppConfig(
    appDisplayName: "Desh",
    appLogo: "mng_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'desh', apiUrl: ApiConfig.baseUrlQA, envTenantPrefix: 'DESH');
  runApp(configuredApp);
}