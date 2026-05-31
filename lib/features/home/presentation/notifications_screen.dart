import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Mark all read')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _buildNotificationGroup('Today'),
          _buildNotificationItem(
            icon: Icons.calendar_today_rounded,
            color: AppColors.primary,
            title: 'Booking Confirmed',
            desc: 'Your booking for Kitchen Cleaning has been confirmed.',
            time: '2h ago',
            isRead: false,
          ),
          _buildNotificationItem(
            icon: Icons.local_offer_rounded,
            color: AppColors.orange,
            title: 'New Promo Code!',
            desc: 'Use code CLEAN50 to get 50% off on your next cleaning.',
            time: '5h ago',
            isRead: false,
          ),
          _buildNotificationGroup('Yesterday'),
          _buildNotificationItem(
            icon: Icons.check_circle_rounded,
            color: AppColors.success,
            title: 'Payment Successful',
            desc: 'Payment of \$89.99 was successful for Booking #BK-2041.',
            time: '1d ago',
            isRead: true,
          ),
          _buildNotificationItem(
            icon: Icons.star_rounded,
            color: AppColors.amber,
            title: 'Rate your service',
            desc: 'How was your experience with John Smith? Rate now.',
            time: '1d ago',
            isRead: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationGroup(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary, fontSize: 13),
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required Color color,
    required String title,
    required String desc,
    required String time,
    required bool isRead,
  }) {
    return Container(
      color: isRead ? Colors.transparent : AppColors.primary.withOpacity(0.03),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    Text(time, style: const TextStyle(color: AppColors.textHint, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
