import 'package:dio/dio.dart';

const String kBaseUrl = 'https://stackfood-admin.6amtech.com';

// Default headers demanded by API
const Map<String, String> kApiHeaders = {
  'Content-Type': 'application/json; charset=UTF-8',
  'zoneId': '[1]',
  'latitude': '23.735129',
  'longitude': '90.425614',
};

Dio buildDio() {
  final dio = Dio(BaseOptions(
    baseUrl: kBaseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    headers: kApiHeaders,
  ));
  dio.interceptors.add(LogInterceptor(responseBody: false, requestBody: false));
  return dio;
}
