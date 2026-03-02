import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../models/api_doctor_model.dart';
import '../services/api_doctor_service_dio.dart';

class ApiDoctorProvider extends ChangeNotifier {
  final ApiDoctorServiceDio _service = ApiDoctorServiceDio();

  List<ApiDoctor> _allDoctors = [];
  List<ApiDoctor> _topDoctors = [];
  Map<int, Uint8List?> _doctorImages = {};

  bool _isLoading = false;
  bool _isLoadingImages = false;
  String? _error;

  // Getters
  List<ApiDoctor> get topDoctors => _topDoctors;
  bool get isLoading => _isLoading;
  bool get isLoadingImages => _isLoadingImages;
  String? get error => _error;

  // دالة لجلب صورة دكتور
  Uint8List? getDoctorImage(int doctorId) => _doctorImages[doctorId];

  // تحميل الدكاترة
  Future<void> loadDoctors() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // 1. نجيب الدكاترة
      _allDoctors = await _service.fetchAllDoctors();

      // 2. نصنف الـ Top Doctors (أول 5 دكاترة)
      _topDoctors = _allDoctors.take(5).toList();

      _isLoading = false;
      notifyListeners();

      // 3. نجيب الصور للـ Top Doctors
      if (_topDoctors.isNotEmpty) {
        _loadTopDoctorsImages();
      }

    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
    }
  }

  // تحميل صور الـ Top Doctors
  Future<void> _loadTopDoctorsImages() async {
    _isLoadingImages = true;
    notifyListeners();

    for (int i = 0; i < _topDoctors.length; i++) {
      final doctor = _topDoctors[i];
      final imageBytes = await _service.fetchDoctorImageAsBytes(doctor.doctorId);

      if (imageBytes != null) {
        _doctorImages[doctor.doctorId] = imageBytes;
      }

      // نحدث UI بعد كل صورة
      notifyListeners();
      await Future.delayed(Duration(milliseconds: 200));
    }

    _isLoadingImages = false;
    notifyListeners();
  }

  // إعادة تحميل
  void refresh() => loadDoctors();
}