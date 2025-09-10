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

  static Future<dynamic> get(String path, int successStatusCode,
      {dynamic onSuccess}) async {
    final url = Uri.parse('${ApiConfig.baseUrl}$path');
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

  static Future<dynamic> apiCall(
      Function httpRequest, int successStatusCode, dynamic onSuccess) async {
    try {
      final response = await httpRequest();
      Map<String, dynamic> responseJson = json.decode(response.body);
      if (response.statusCode == successStatusCode) {
        if (onSuccess != null) {
          return onSuccess();
        } else {
          return responseJson;
        }
      } else {
        return convertAndNotifyError(responseJson);
      }
    } catch (e) {
      return Constants.errorMessages['CURFOX-ERROR-DEFAULT']!;
    }
  }

  static Future<Map<String, String>> buildHeaders({bool formData = false}) async {
    String? token = await CacheService.getJWTToken();
    Map<String, String> headers = {
      'Content-Type': formData ? 'multipart/form-data' : 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'X-tenant': ApiConfig.tenant,
    };
    return headers;
  }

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
    
    final request = http.MultipartRequest(requestType, url);

    Map<String, String> headers = await buildHeaders(formData: true);
    headers.remove('Content-Type'); 
    request.headers.addAll(headers);

    request.fields.addAll(payload);
   
    if (signature != null) {
      request.files.add(await http.MultipartFile.fromPath(
        'file',
        signature.path,
        filename: 'signature.${p.extension(signature.path).replaceAll('.', '')}',
        contentType: MediaType("image", p.extension(signature.path).replaceAll('.', '')),
      ));
    }

    if (proofImages.isNotEmpty) {
      for (int i = 0; i < proofImages.length; i++) {
        File imageFile = proofImages[i];
        String fileName =
            'proof_image_$i.${p.extension(imageFile.path).replaceAll('.', '')}';
        
        request.files.add(await http.MultipartFile.fromPath(
          'proof_files[$i]', 
          imageFile.path,
          filename: fileName,
          contentType:
              MediaType("image", p.extension(imageFile.path).replaceAll('.', '')),
        ));
      }
    }
    
    dynamic streamedResponse = await request.send();
    http.Response response = await http.Response.fromStream(streamedResponse);
   
    return response;
  }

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
    
    final request = http.MultipartRequest(requestType, url);

    Map<String, String> headers = await buildHeaders(formData: true);
    headers.remove('Content-Type');
    request.headers.addAll(headers);
    request.fields.addAll(payload);
  
    if (proofImages.isNotEmpty) {
      for (int i = 0; i < proofImages.length; i++) {
        File imageFile = proofImages[i];
        String fileName =
            'proof_image_$i.${p.extension(imageFile.path).replaceAll('.', '')}';
        
      
        request.files.add(await http.MultipartFile.fromPath(
          'proof_files[$i]',
          imageFile.path,
          filename: fileName,
          contentType:
              MediaType("image", p.extension(imageFile.path).replaceAll('.', '')),
        ));
      }
    }
    
    dynamic streamedResponse = await request.send();
    http.Response response = await http.Response.fromStream(streamedResponse);
    
    return response;
  }
}
