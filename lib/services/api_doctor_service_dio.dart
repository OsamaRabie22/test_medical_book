import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../models/api_doctor_model.dart';

class ApiDoctorServiceDio {
  static const String baseUrl =
      'https://expansively-nuciform-saran.ngrok-free.dev/api';

  late final Dio _dio;

  ApiDoctorServiceDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        headers: {
          'ngrok-skip-browser-warning': 'true',
        },
        connectTimeout: Duration(seconds: 15),
        receiveTimeout: Duration(seconds: 15),
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print('🌐 ${options.method} ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print('📥 ${response.statusCode} - ${response.realUri.path}');
          return handler.next(response);
        },
        onError: (error, handler) {
          print('🔥 ${error.message}');
          return handler.next(error);
        },
      ),
    );
  }

  // جلب كل الدكاترة
  Future<List<ApiDoctor>> fetchAllDoctors() async {
    try {
      final response = await _dio.get(
        '/DoctorProfile/all',
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        print('✅ Found ${data.length} doctors');
        return data.map((json) => ApiDoctor.fromJson(json)).toList();
      }
      return [];
    } on DioException catch (e) {
      print('🔥 Dio Error: ${e.message}');
      return [];
    }
  }

  // جلب صورة دكتور كـ bytes
  Future<Uint8List?> fetchDoctorImageAsBytes(int doctorId) async {
    try {
      final response = await _dio.get(
        '/DoctorProfile/$doctorId/image',
        options: Options(
          responseType: ResponseType.bytes,
          headers: {'Accept': '*/*'},
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Image loaded for doctor $doctorId');
        return response.data as Uint8List;
      }
      return null;
    } on DioException catch (e) {
      print('🔥 Image error for doctor $doctorId: ${e.message}');
      return null;
    }
  }
}