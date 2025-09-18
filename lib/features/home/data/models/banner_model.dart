import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/banner.dart';

class BannerModel extends BannerEntity {
  BannerModel({
    required super.id,
    required super.imageUrl,
    required super.link,
    required super.validUntil,
    required super.isActive,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json, String id) {
    return BannerModel(
      id: id,
      imageUrl: json['imageUrl'] ?? '',
      link: json['link'] ?? '',
      validUntil: json['validUntil'] != null
          ? (json['validUntil'] as Timestamp).toDate()
          : null,
      isActive: json['isActive'] ?? false,
    );
  }
}
