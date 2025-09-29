import 'apiService.dart';
import 'package:curfox/infrastructure/models/data/setting/statusSetting.dart';

class SettingService {
  static const _settingResource = '/admin/settings';

  static Future<dynamic> fetchBusinessSettingDetails() async {
    print("🏪 Fetching business settings");
    final response = await ApiService.get('$_settingResource/business', 200);
    print("🏪 Business settings response: $response");
    try {
      return response["data"];
    } catch (e) {
      print("💥 Error parsing business settings: $e");
      return response;
    }
  }

  static Future<dynamic> fetchOrderSetting() async {
    print("📦 Fetching order settings");
    final response = await ApiService.get('$_settingResource/order', 200);
    print("📦 Order settings response: $response");
    try {
      return response["data"];
    } catch (e) {
      print("💥 Error parsing order settings: $e");
      return response;
    }
  }

  //   static Future<dynamic> fetchStatusSetting() async {
  //   print("📦 Fetching status settings");
  //   final response = await ApiService.get('/admin/status?paginate=20&page=2', 200);
  //   print("📦 Status settings response: $response");
  //   try {
  //     return response["data"];
  //   } catch (e) {
  //     print("💥 Error parsing status settings: $e");
  //     return response;
  //   }
  // }
  static Future<StatusSetting?> fetchCus1Status() async {
  print("📦 Fetching status settings");

  final response = await ApiService.get('/admin/status?paginate=20&page=2', 200);
  print("📦 Status settings response: $response");
  print("📦 Response type: ${response.runtimeType}");
  
  // Log the full response for debugging
  if (response is Map<String, dynamic>) {
    print("📦 Response keys: ${response.keys.toList()}");
    if (response.containsKey('data') && response['data'] is List) {
      List data = response['data'];
      print("📦 Data list length: ${data.length}");
      print("📦 First few items: ${data.take(5).toList()}");
      
      // Log all items with key 'cus_1'
      List cus1Items = data.where((item) => item is Map && item['key'] == 'cus_1').toList();
      print("📦 Found ${cus1Items.length} items with key 'cus_1': $cus1Items");
    }
  }

  try {
    final List data = response["data"];

    final target = data.firstWhere(
      (item) => item['key'] == 'cus_1',
      orElse: () => null,
    );

    if (target != null) {
      print("🎯 Found target status setting: $target");
      return StatusSetting.fromJson(Map<String, dynamic>.from(target));
    } else {
      print("⚠️ No status found with key 'cus_1'");
      // Log all available keys for debugging
      Set<String> availableKeys = Set();
      for (var item in data) {
        if (item is Map && item.containsKey('key')) {
          availableKeys.add(item['key']);
        }
      }
      print("📋 Available status keys: $availableKeys");
      return null;
    }
  } catch (e) {
    print("💥 Error parsing status settings: $e");
    // Log stack trace for better debugging
    print("💥 Stack trace: ${StackTrace.current}");
    return null;
  }
}
 
}