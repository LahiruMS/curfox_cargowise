// import 'dart:convert';
// import 'package:curfox/helpers/cacheService.dart';
// import 'package:curfox/helpers/constants.dart';
// import 'package:curfox/helpers/mixins.dart';
// import 'package:http/http.dart' as http;
// import 'package:path/path.dart' as p;
// import 'package:http_parser/http_parser.dart';
// import 'apiConfig.dart';

// class ApiService {
//   static Future<dynamic> get(String path, int successStatusCode,
//       {dynamic onSuccess}) async {
//     final url = Uri.parse('${ApiConfig.baseUrl}$path');
//     return await apiCall(() async {
//       return await http.get(
//         url,
//         headers: await buildHeaders(),
//       );
//     }, successStatusCode, onSuccess);
//   }

//   static Future<dynamic> post(
//       String path, int successStatusCode, dynamic payload,
//       {dynamic onSuccess, formData = false, file}) async {
//     final url = Uri.parse('${ApiConfig.baseUrl}$path');
//     return await apiCall(() async {
//       if (formData) {
//         return await multipartRequest('POST', url, payload, file);
//       } else {
//         return await http.post(
//           url,
//           headers: await buildHeaders(),
//           body: payload == null ? {} : jsonEncode(payload),
//         );
//       }
//     }, successStatusCode, onSuccess);
//   }

//   static Future<dynamic> put(
//       String path, int successStatusCode, dynamic payload,
//       {dynamic onSuccess, formData = false, file}) async {
//     final url = Uri.parse('${ApiConfig.baseUrl}$path');
//     return await apiCall(() async {
//       if (formData) {
//         return await multipartRequest('PUT', url, payload, file);
//       } else {
//         return await http.put(
//           url,
//           headers: await buildHeaders(),
//           body: payload == null ? {} : jsonEncode(payload),
//         );
//       }
//     }, successStatusCode, onSuccess);
//   }

//   static Future<dynamic> delete(String path, int successStatusCode,
//       {dynamic onSuccess}) async {
//     final url = Uri.parse('${ApiConfig.baseUrl}$path');
//     return await apiCall(() async {
//       return await http.delete(
//         url,
//         headers: await buildHeaders(),
//       );
//     }, successStatusCode, onSuccess);
//   }

//   static Future<dynamic> apiCall(
//       Function httpRequest, int successStatusCode, dynamic onSuccess) async {
//     try {
//       final response = await httpRequest();
//       print("📥 API Response Status: ${response.statusCode}");
//       print("📥 API Response Body: ${response.body}");
//       Map<String, dynamic> responseJson = json.decode(response.body);
//       if (response.statusCode == successStatusCode) {
//         if (onSuccess != null) {
//           return onSuccess();
//         } else {
//           return responseJson;
//         }
//       } else {
//         print("❌ API Error - Status: ${response.statusCode}, Response: $responseJson");
//         return convertAndNotifyError(responseJson);
//       }
//     } catch (e) {
//       print("💥 API Exception: $e");
//       return Constants.errorMessages['CURFOX-ERROR-DEFAULT']!;
//     }
//   }

//   static Future<Map<String, String>> buildHeaders({formData = false}) async {
//     String? token = await CacheService.getJWTToken();
//     Map<String, String> headers = {
//       'Content-Type': formData ? 'multipart/form-data' : 'application/json',
//       'Accept': 'application/json',
//       'Authorization': 'Bearer $token',
//       'X-tenant': ApiConfig.tenant,
//     };
//     return headers;
//   }

//   static multipartRequest(requestType, url, payload, file) async {
//     final request = http.MultipartRequest(requestType, url);
//     request.headers.addAll(await buildHeaders(formData: true));
//     request.fields.addAll(Map<String, String>.from(payload));
//     if (file != null) {
//       request.files.add(await http.MultipartFile.fromPath(
//         'file',
//         file.path,
//         contentType: new MediaType("image", p.extension(file.path)),
//       ));
//     }
//     dynamic streamedResponse = await request.send();
//     return await http.Response.fromStream(streamedResponse);
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:curfox/helpers/cacheService.dart';
import 'package:curfox/helpers/constants.dart';
import 'package:curfox/helpers/mixins.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:http_parser/http_parser.dart';
import 'apiConfig.dart';

class ApiService {
  /// ----------------------
  /// Standard HTTP Methods
  /// ----------------------

  static Future<dynamic> get(String path, int successStatusCode, 
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    print("🌐 API GET Request: $url");
    print("📋 Headers: ${await buildHeaders()}");
    return await apiCall(() async {
      return await http.get(
        url,
        headers: await buildHeaders(),
      );
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> post(
      String path, int successStatusCode, dynamic payload,
      {dynamic onSuccess, formData = false, File? file}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    print("🌐 API POST Request: $url");
    print("📋 Headers: ${await buildHeaders()}");
    print("📤 Payload: $payload");
    return await apiCall(() async {
      if (formData) {
        return await multipartRequest('POST', url, payload, file);
      } else {
        return await http.post(
          url,
          headers: await buildHeaders(),
          body: payload == null ? {} : jsonEncode(payload),
        );
      }
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> put(
      String path, int successStatusCode, dynamic payload,
      {dynamic onSuccess, formData = false, File? file}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    print("🌐 API PUT Request: $url");
    print("📋 Headers: ${await buildHeaders()}");
    print("📤 Payload: $payload");
    return await apiCall(() async {
      if (formData) {
        return await multipartRequest('PUT', url, payload, file);
      } else {
        return await http.put(
          url,
          headers: await buildHeaders(),
          body: payload == null ? {} : jsonEncode(payload),
        );
      }
    }, successStatusCode, onSuccess);
  }

  static Future<dynamic> delete(String path, int successStatusCode,
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      return await http.delete(
        url,
        headers: await buildHeaders(),
      );
    }, successStatusCode, onSuccess);
  }

  /// ----------------------
  /// API Call Wrapper
  /// ----------------------
  static Future<dynamic> apiCall(
      Function httpRequest, int successStatusCode, dynamic onSuccess) async {
    try {
      final response = await httpRequest();
      print("📥 API Response Status: ${response.statusCode}");
      print("📥 API Response Body Length: ${response.body.length}");
      // Only print first 1000 characters of response body to avoid overwhelming logs
      String responseBody = response.body;
      if (responseBody.length > 1000) {
        responseBody = responseBody.substring(0, 1000) + '... (truncated)';
      }
      // print("📥 API Response Body: $responseBody");
      print("   Response Body (Raw JSON): ${response.body}");
      
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == successStatusCode) {
        if (onSuccess != null) {
          return onSuccess(responseJson);
        } else {
          return responseJson;
        }
      } else {
        print("❌ API Error - Status: ${response.statusCode}, Response: $responseJson");
        return convertAndNotifyError(responseJson);
      }
    } catch (e) {
      print("💥 API Exception: $e");
      return Constants.errorMessages['CURFOX-ERROR-DEFAULT']!;
    }
  }

  /// ----------------------
  /// Headers
  /// ----------------------
  static Future<Map<String, String>> buildHeaders({bool formData = false}) async {
    String? token = await CacheService.getJWTToken();
    print("🎫 JWT Token: $token");
    Map<String, String> headers = {
      'Content-Type': formData ? 'multipart/form-data' : 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'X-tenant': ApiConfig.tenant,
    };
    print("📋 Building headers: $headers");
    return headers;
  }

  /// ----------------------
  /// Single File Multipart
  /// ----------------------
  static Future<http.Response> multipartRequest(
      String requestType, Uri url, Map<String, String> payload, File? file) async {
    final request = http.MultipartRequest(requestType, url);
    request.headers.addAll(await buildHeaders(formData: true));
    request.fields.addAll(payload);
    if (file != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'file',
        file.path,
        contentType: MediaType("image", p.extension(file.path).replaceAll('.', '')),
      ));
    }
    dynamic streamedResponse = await request.send();
    return await http.Response.fromStream(streamedResponse);
  }

  /// ----------------------
  /// New: Signature + Multiple Files Multipart
  /// ----------------------
  static Future<dynamic> postWithSignatureAndMultipleFiles(
      String path,
      int successStatusCode,
      Map<String, String> payload,
      File signature,
      List<File> proofImages,
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      return await multipartRequestWithSignatureAndMultipleFiles('POST', url, payload, signature, proofImages);
    }, successStatusCode, onSuccess);
  }

  static Future<http.Response> multipartRequestWithSignatureAndMultipleFiles(
      String requestType,
      Uri url,
      Map<String, String> payload,
      File signature,
      List<File> proofImages) async {
    print("🔐 Creating multipart request with signature and multiple files");
    print("  - URL: $url");
    print("  - Request Type: $requestType");
    print("  - Payload fields: ${payload.keys.toList()}");
    print("  - Signature file: ${signature.path}");
    print("  - Number of proof images: ${proofImages.length}");
    
    final request = http.MultipartRequest(requestType, url);

    // Add headers
    Map<String, String> headers = await buildHeaders(formData: true);
    headers.remove('Content-Type'); // MultipartRequest sets this automatically
    request.headers.addAll(headers);
    
    print("  - Headers: ${request.headers}");

    // Add form fields
    request.fields.addAll(payload);
    print("  - Form fields added: ${request.fields}");

    // Add signature file
    if (signature != null) {
      print("  - Adding signature file: ${signature.path} (${await signature.length()} bytes)");
      request.files.add(await http.MultipartFile.fromPath(
        'file', // Signature field name
        signature.path,
        filename: 'signature.${p.extension(signature.path).replaceAll('.', '')}',
        contentType: MediaType("image", p.extension(signature.path).replaceAll('.', '')),
      ));
    }

    // Add multiple proof images
    if (proofImages.isNotEmpty) {
      for (int i = 0; i < proofImages.length; i++) {
        File imageFile = proofImages[i];
        String fileName =
            'proof_image_$i.${p.extension(imageFile.path).replaceAll('.', '')}';
        
        print("  - Adding proof image $i: $fileName (${await imageFile.length()} bytes)");
        
        request.files.add(await http.MultipartFile.fromPath(
          'proof_files[$i]', // Proof images field name
          imageFile.path,
          filename: fileName,
          contentType:
              MediaType("image", p.extension(imageFile.path).replaceAll('.', '')),
        ));
      }
    }
    
    print("🚀 Sending multipart request with signature and images...");
    dynamic streamedResponse = await request.send();
    http.Response response = await http.Response.fromStream(streamedResponse);
    
    print("📲 Response received:");
    print("  - Status Code: ${response.statusCode}");
    print("  - Content Length: ${response.headers['content-length'] ?? 'unknown'}");
    print("  - Response Body: ${response.body.length > 200 ? response.body.substring(0, 200) + '...' : response.body}");
    
    return response;
  }

  /// ----------------------
  /// New: Multiple Files Multipart
  /// ----------------------
  static Future<dynamic> postWithMultipleFiles(
      String path,
      int successStatusCode,
      Map<String, String> payload,
      List<File> proofImages,
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
    return await apiCall(() async {
      return await multipartRequestWithMultipleFiles('POST', url, payload, proofImages);
    }, successStatusCode, onSuccess);
  }

  static Future<http.Response> multipartRequestWithMultipleFiles(
      String requestType,
      Uri url,
      Map<String, String> payload,
      List<File> proofImages) async {
    print("🌐 Creating multipart request with multiple files");
    print("  - URL: $url");
    print("  - Request Type: $requestType");
    print("  - Payload fields: ${payload.keys.toList()}");
    print("  - Number of files: ${proofImages.length}");
    
    final request = http.MultipartRequest(requestType, url);

    // Add headers
    Map<String, String> headers = await buildHeaders(formData: true);
    headers.remove('Content-Type'); // MultipartRequest sets this automatically
    request.headers.addAll(headers);
    
    print("  - Headers: ${request.headers}");

    // Add form fields
    request.fields.addAll(payload);
    print("  - Form fields added: ${request.fields}");

    // Add multiple files
    if (proofImages.isNotEmpty) {
      for (int i = 0; i < proofImages.length; i++) {
        File imageFile = proofImages[i];
        String fileName =
            'proof_image_$i.${p.extension(imageFile.path).replaceAll('.', '')}';
        
        print("  - Adding file $i: $fileName (${await imageFile.length()} bytes)");
        
        request.files.add(await http.MultipartFile.fromPath(
          'proof_files[$i]',
          imageFile.path,
          filename: fileName,
          contentType:
              MediaType("image", p.extension(imageFile.path).replaceAll('.', '')),
        ));
      }
    }
    
    print("🚀 Sending multipart request...");
    dynamic streamedResponse = await request.send();
    http.Response response = await http.Response.fromStream(streamedResponse);
    
    print("📲 Response received:");
    print("  - Status Code: ${response.statusCode}");
    print("  - Content Length: ${response.headers['content-length'] ?? 'unknown'}");
    print("  - Response Body: ${response.body.length > 200 ? response.body.substring(0, 200) + '...' : response.body}");
    
    return response;
  }
}
