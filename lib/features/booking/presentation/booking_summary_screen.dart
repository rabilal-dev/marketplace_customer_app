import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/mock_data.dart';

class BookingSummaryScreen extends StatelessWidget {
  const BookingSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = MockData.services[0];
    const double tax = 5.00;
    const double discount = 10.00;
    final double total = service.price + tax - discount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Summary', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildServiceCard(context, service),
            const SizedBox(height: 32),
            _buildDetailSection('Appointment Details', [
              _buildDetailRow('Date', 'May 25, 2026'),
              _buildDetailRow('Time', '10:00 AM'),
              _buildDetailRow('Address', '123 Market St, San Francisco'),
            ]),
            const SizedBox(height: 32),
            _buildDetailSection('Price Breakdown', [
              _buildDetailRow('Service Fee', '\$${service.price.toStringAsFixed(2)}'),
              _buildDetailRow('Tax & VAT', '\$${tax.toStringAsFixed(2)}'),
              _buildDetailRow('Discount', '-\$${discount.toStringAsFixed(2)}', isDiscount: true),
              const Divider(height: 32),
              _buildDetailRow('Total Amount', '\$${total.toStringAsFixed(2)}', isTotal: true),
            ]),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => context.push('/payment'),
              child: const Text('Proceed to Payment'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, dynamic service) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(service.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  'By ${service.provider.name}',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: isDiscount ? AppColors.success : (isTotal ? AppColors.primary : AppColors.textPrimary),
              fontWeight: FontWeight.bold,
              fontSize: isTotal ? 20 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
