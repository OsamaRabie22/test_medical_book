import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../models/api_doctor_model.dart';
import '../../providers/api_doctor_provider.dart';
import 'booking_page.dart';
import 'home_page.dart';

class TopDoctorsSection extends StatefulWidget {
  const TopDoctorsSection({super.key});

  @override
  State<TopDoctorsSection> createState() => _TopDoctorsSectionState();
}

class _TopDoctorsSectionState extends State<TopDoctorsSection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApiDoctorProvider>(context, listen: false).loadDoctors();
    });
  }

  void _navigateToSearchPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomePage(initialIndex: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scale = ResponsiveUtils.getScale(context);
    final isTablet = ResponsiveUtils.isTablet(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 20 * scale : 16 * scale),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20 * scale),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8 * scale,
            offset: Offset(0, 2 * scale),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Top Doctors",
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.primaryDark,
                  fontSize: isTablet ? 24 * scale : 22 * scale,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => _navigateToSearchPage(context),
                child: Text(
                  "See All",
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.primary,
                    fontSize: isTablet ? 16 * scale : 14 * scale,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
          SizedBox(height: isTablet ? 20 * scale : 16 * scale),
          Consumer<ApiDoctorProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return _buildLoadingState(scale, isTablet);
              }
              if (provider.error != null) {
                return _buildErrorState(scale, isTablet, provider);
              }
              if (provider.topDoctors.isEmpty) {
                return _buildEmptyState(scale, isTablet);
              }
              return Stack(
                children: [
                  SizedBox(
                    height: isTablet ? 220 * scale : 200 * scale,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.topDoctors.length,
                      itemBuilder: (context, index) {
                        final doctor = provider.topDoctors[index];
                        return _buildDoctorCard(
                          context, doctor, scale, isTablet,
                        );
                      },
                    ),
                  ),
                  if (provider.isLoadingImages)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: LinearProgressIndicator(
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(double scale, bool isTablet) {
    return SizedBox(
      height: isTablet ? 220 * scale : 200 * scale,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppColors.primary),
            SizedBox(height: 10 * scale),
            Text('Loading doctors...', style: TextStyle(fontSize: 14 * scale)),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(double scale, bool isTablet, ApiDoctorProvider provider) {
    return SizedBox(
      height: isTablet ? 220 * scale : 200 * scale,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 40 * scale),
            SizedBox(height: 8 * scale),
            Text(provider.error ?? 'Failed to load doctors', style: TextStyle(color: Colors.red)),
            SizedBox(height: 8 * scale),
            ElevatedButton(onPressed: () => provider.loadDoctors(), child: Text('Try Again')),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(double scale, bool isTablet) {
    return SizedBox(
      height: isTablet ? 220 * scale : 200 * scale,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info_outline, color: AppColors.grey, size: 40 * scale),
            SizedBox(height: 8 * scale),
            Text('No top doctors available', style: TextStyle(color: AppColors.greyDark)),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorCard(
      BuildContext context,
      ApiDoctor doctor,
      double scale,
      bool isTablet,
      ) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => BookingPage(
        //       doctorName: doctor.name,
        //       specialty: doctor.specialty,
        //       doctorId: doctor.doctorId,
        //     ),
        //   ),
        // );
      },
      child: Container(
        width: isTablet ? 160 * scale : 140 * scale,
        margin: EdgeInsets.only(right: 16 * scale),
        decoration: BoxDecoration(
          color: AppColors.scaffoldBackground,
          borderRadius: BorderRadius.circular(16 * scale),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6 * scale,
              offset: Offset(0, 2 * scale),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16 * scale),
                    topRight: Radius.circular(16 * scale),
                  ),
                  child: Container(
                    width: double.infinity,
                    height: isTablet ? 120 * scale : 110 * scale,
                    color: Colors.grey[200],
                    child: _buildDoctorImage(context, doctor, scale),
                  ),
                ),
                if (doctor.averageRating != null)
                  Positioned(
                    top: 8 * scale,
                    right: 8 * scale,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8 * scale, vertical: 4 * scale),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: isTablet ? 16 * scale : 14 * scale),
                          SizedBox(width: 3 * scale),
                          Text(
                            doctor.averageRating!.toStringAsFixed(1),
                            style: TextStyle(color: AppColors.white, fontSize: isTablet ? 14 * scale : 12 * scale),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Dr. ${doctor.name}", style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold, fontSize: isTablet ? 16 * scale : 14 * scale,
                  ), maxLines: 1, overflow: TextOverflow.ellipsis),
                  SizedBox(height: 4 * scale),
                  Text(doctor.specialty, style: AppTextStyles.bodyMedium.copyWith(
                    fontSize: isTablet ? 14 * scale : 12 * scale, color: AppColors.greyDark,
                  ), maxLines: 1, overflow: TextOverflow.ellipsis),
                  SizedBox(height: 6 * scale),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.red.shade400, size: isTablet ? 16 * scale : 14 * scale),
                      SizedBox(width: 4 * scale),
                      Expanded(child: Text(doctor.location, style: AppTextStyles.bodySmall.copyWith(
                        fontSize: isTablet ? 12 * scale : 11 * scale, color: AppColors.grey,
                      ), maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorImage(BuildContext context, ApiDoctor doctor, double scale) {
    final imageBytes = Provider.of<ApiDoctorProvider>(context).getDoctorImage(doctor.doctorId);

    if (imageBytes != null) {
      return Image.memory(imageBytes, fit: BoxFit.cover);
    }

    final provider = Provider.of<ApiDoctorProvider>(context, listen: false);
    if (provider.isLoadingImages) {
      return Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary));
    }

    return Icon(Icons.person, size: 40 * scale, color: Colors.grey[500]);
  }
}