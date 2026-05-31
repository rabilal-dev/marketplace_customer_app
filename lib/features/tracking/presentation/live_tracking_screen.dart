import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/mock_data.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = MockData.providers[0];
    final LatLng providerLocation = const LatLng(37.7749, -122.4194);
    final LatLng destinationLocation = const LatLng(37.7849, -122.4094);

    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: providerLocation,
              initialZoom: 14,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.marketplace.customer',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: destinationLocation,
                    width: 40,
                    height: 40,
                    child: const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 40),
                  ),
                  Marker(
                    point: providerLocation,
                    width: 50,
                    height: 50,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primary, width: 2),
                          ),
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(provider.avatar),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                            child: const Icon(Icons.directions_car_filled_rounded, color: Colors.white, size: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [providerLocation, destinationLocation],
                    color: AppColors.primary,
                    strokeWidth: 4,
                  ),
                ],
              ),
            ],
          ),
          _buildTopOverlay(context),
          _buildBottomStatusSheet(context, provider),
        ],
      ),
    );
  }

  Widget _buildTopOverlay(BuildContext context) {
    return Positioned(
      top: 60,
      left: 20,
      right: 20,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: AppColors.textPrimary),
              onPressed: () => context.pop(),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Row(
              children: const [
                Icon(Icons.access_time_filled_rounded, size: 16, color: AppColors.primary),
                SizedBox(width: 8),
                Text(
                  'Arriving in 12 mins',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 40), // Placeholder to balance back button
        ],
      ),
    );
  }

  Widget _buildBottomStatusSheet(BuildContext context, dynamic provider) {
    final double maxHeight = math.min(380, MediaQuery.of(context).size.height * 0.6);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: maxHeight,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))],
        ),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 24),
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(provider.avatar),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(provider.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded, color: AppColors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text('${provider.rating} (${provider.reviewsCount} reviews)', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      _buildIconAction(Icons.chat_bubble_rounded, () => context.push('/chat-room')),
                      const SizedBox(width: 12),
                      _buildIconAction(Icons.call_rounded, () {}),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              _buildTimeline(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconAction(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
    );
  }

  Widget _buildTimeline() {
    final items = [
      {'title': 'Booking Confirmed', 'subtitle': '10:00 AM', 'completed': true},
      {'title': 'Professional Assigned', 'subtitle': '10:15 AM', 'completed': true},
      {'title': 'Arriving to Location', 'subtitle': 'Heading your way', 'completed': true},
      {'title': 'Service Started', 'subtitle': 'Not started yet', 'completed': false},
    ];

    return Column(
      children: List.generate(items.length, (i) {
        final it = items[i];
        final bool isLast = i == items.length - 1;
        return _buildTimelineItem(it['title'] as String, it['subtitle'] as String, it['completed'] as bool, isLast);
      }),
    );
  }

  Widget _buildTimelineItem(String title, String subtitle, bool isCompleted, bool isLast) {
    return SizedBox(
      height: 60,
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: isCompleted ? AppColors.primary : Colors.white,
                  border: Border.all(color: AppColors.primary, width: 2),
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: AppColors.border)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: isCompleted ? FontWeight.bold : FontWeight.w500,
                    color: isCompleted ? AppColors.textPrimary : AppColors.textHint,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
