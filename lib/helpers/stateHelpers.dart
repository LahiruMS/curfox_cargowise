import 'package:curfox/infrastructure/models/data/setting/businessSetting.dart';
import 'package:curfox/infrastructure/models/data/setting/orderSetting.dart';
import 'package:curfox/infrastructure/models/data/setting/statusSetting.dart';

class StateHelpers {
  static String selectedOrderType = "";

  //orderList screen
  static int selectedTabIndex = 0;

  //settings
  static Map<String,dynamic> appSettings = {
    'vibration': true,
    'notifications': true,
  };
  static late BusinessSetting businessSettings;
  static late OrderSetting orderSettings;
  static StatusSetting? statusSettings; // Remove 'late' keyword to avoid LateInitializationError
}