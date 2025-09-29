import 'package:intl/intl.dart';
import 'constants.dart';

convertAndNotifyError(dynamic error){
  // Handle HTTP 403 Forbidden specifically
  if (error['message'] != null && error['message'].toString().contains('Forbidden')) {
    return "Access denied: You don't have permission to perform this action. Please contact your administrator.";
  }
  
  if (error['message'] == null)
    return Constants.errorMessages['CURFOX-ERROR-DEFAULT']!;
  if (error['message'].runtimeType == String)
    return error['message'];
  if (error['message'].runtimeType == [].runtimeType){
    String firstKey = '';
    error['message'].forEach((key, value) {
      if (firstKey == '') {
        firstKey = key;
      }
    });
    return error['message'][firstKey]['error'];
  }
  Map<String, dynamic> tempmap = {};
  if (error['message'].runtimeType == tempmap.runtimeType){
    String firstError = '';
    error['message'].forEach((key, value) {
      if (firstError == '') {
        firstError = value['error'];
      }
    });
    return firstError;
  }
}

numberWithCommas(num){
  if(num==null) num=0;
  dynamic formatter = NumberFormat('###,000.00');
  return formatter.format(num);
}