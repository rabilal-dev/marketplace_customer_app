import 'package:flutter/material.dart';
import 'models.dart';
import '../constants/app_colors.dart';

class MockData {
  static final List<Category> categories = [
    Category(id: '1', name: 'Cleaning', icon: Icons.cleaning_services_rounded),
    Category(id: '2', name: 'Repair', icon: Icons.build_rounded),
    Category(id: '3', name: 'Painting', icon: Icons.format_paint_rounded),
    Category(id: '4', name: 'Plumbing', icon: Icons.plumbing_rounded),
    Category(id: '5', name: 'Electric', icon: Icons.electrical_services_rounded),
    Category(id: '6', name: 'Laundry', icon: Icons.local_laundry_service_rounded),
    Category(id: '7', name: 'Appliance', icon: Icons.kitchen_rounded),
    Category(id: '8', name: 'Beauty', icon: Icons.face_rounded),
  ];

  static final List<ServiceProvider> providers = [
    ServiceProvider(
      id: 'p1',
      name: 'John Smith',
      avatar: 'https://i.pravatar.cc/150?u=p1',
      rating: 4.8,
      reviewsCount: 124,
    ),
    ServiceProvider(
      id: 'p2',
      name: 'Sarah Wilson',
      avatar: 'https://i.pravatar.cc/150?u=p2',
      rating: 4.9,
      reviewsCount: 89,
    ),
    ServiceProvider(
      id: 'p3',
      name: 'David Brown',
      avatar: 'https://i.pravatar.cc/150?u=p3',
      rating: 4.7,
      reviewsCount: 256,
    ),
  ];

  static final List<Service> services = [
    Service(
      id: 's1',
      title: 'Full Home Cleaning',
      categoryId: '1',
      price: 89.99,
      description: 'Deep cleaning for your entire home including kitchen and bathrooms.',
      imageUrl: 'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=800',
      provider: providers[0],
    ),
    Service(
      id: 's2',
      title: 'AC Repair & Service',
      categoryId: '2',
      price: 45.00,
      description: 'Professional AC maintenance and repair service for all brands.',
      imageUrl: 'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=800',
      provider: providers[1],
    ),
    Service(
      id: 's3',
      title: 'Kitchen Deep Clean',
      categoryId: '1',
      price: 59.99,
      description: 'Specialized deep cleaning for kitchen appliances and surfaces.',
      imageUrl: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=800',
      provider: providers[2],
    ),
    Service(
      id: 's4',
      title: 'Wall Painting',
      categoryId: '3',
      price: 150.00,
      description: 'High-quality wall painting with premium finish and cleanup.',
      imageUrl: 'https://images.unsplash.com/photo-1589939705384-5185138a04b9?w=800',
      provider: providers[0],
    ),
  ];

  static final List<Promotion> promotions = [
    Promotion(
      id: 'promo1',
      title: 'Summer Flash Sale',
      subtitle: 'Get 30% off on all AC services',
      code: 'SUMMER30',
      imageUrl: 'https://images.unsplash.com/photo-1523217582562-09d0def993a6?w=800',
      backgroundColor: AppColors.primary,
    ),
    Promotion(
      id: 'promo2',
      title: 'Welcome Offer',
      subtitle: 'Flat \$20 off on your first booking',
      code: 'HELLO20',
      imageUrl: 'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?w=800',
      backgroundColor: AppColors.secondary,
    ),
  ];
}
