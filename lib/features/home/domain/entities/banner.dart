class BannerEntity {
  final String id;
  final String imageUrl;
  final String link;
  final DateTime? validUntil;
  final bool isActive;

  BannerEntity({
    required this.id,
    required this.imageUrl,
    required this.link,
    required this.validUntil,
    required this.isActive,
  });
}
