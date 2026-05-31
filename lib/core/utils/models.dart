import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final IconData icon;

  Category({required this.id, required this.name, required this.icon});
}

class ServiceProvider {
  final String id;
  final String name;
  final String avatar;
  final double rating;
  final int reviewsCount;
  final bool isVerified;

  ServiceProvider({
    required this.id,
    required this.name,
    required this.avatar,
    required this.rating,
    required this.reviewsCount,
    this.isVerified = true,
  });
}

class Service {
  final String id;
  final String title;
  final String categoryId;
  final double price;
  final String description;
  final String imageUrl;
  final ServiceProvider provider;

  Service({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.provider,
  });
}

class Promotion {
  final String id;
  final String title;
  final String subtitle;
  final String code;
  final String imageUrl;
  final Color backgroundColor;

  Promotion({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.code,
    required this.imageUrl,
    required this.backgroundColor,
  });
}
