// [file name]: lib/models/booking_model.dart

import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class Booking {
  final int? bookingId;
  final int doctorId;
  final String doctorName;
  final String specialty;
  final String? status;
  final String date;
  final String time;
  final String location;
  final double? consultationFee;
  bool isSaved;
  final double rating;
  final String? diagnosis;
  final List<String>? previousDiagnoses;

  Booking({
    this.bookingId,
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    this.status,
    required this.date,
    required this.time,
    required this.location,
    this.consultationFee,
    this.isSaved = false,
    this.rating = 0.0,
    this.diagnosis,
    this.previousDiagnoses,
  });

  Color get statusColor {
    return getStatusColor(status ?? 'Upcoming');
  }

  Color get statusBackground {
    return getStatusBackground(status ?? 'Upcoming');
  }

  static Color getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return AppColors.success;
      case 'Cancelled':
        return AppColors.error;
      case 'Upcoming':
        return AppColors.primary;
      default:
        return AppColors.grey;
    }
  }

  static Color getStatusBackground(String status) {
    switch (status) {
      case 'Completed':
        return AppColors.success.withOpacity(0.1);
      case 'Cancelled':
        return AppColors.error.withOpacity(0.1);
      case 'Upcoming':
        return AppColors.primary.withOpacity(0.1);
      default:
        return AppColors.grey.withOpacity(0.1);
    }
  }
}

class PaymentConfirmation {
  final Booking booking;
  final String status;

  PaymentConfirmation({
    required this.booking,
    required this.status,
  });
}