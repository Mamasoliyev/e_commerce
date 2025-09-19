
import 'package:e_commerce/features/profile/domain/entities/address_entity.dart';

class AddressModel extends Address {
  AddressModel({
    required super.label,
    required super.street,
    required super.city,
    required super.zip,
    required super.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      label: json['label'] ?? '',
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      zip: json['zip'] ?? '',
      isDefault: json['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'label': label,
    'street': street,
    'city': city,
    'zip': zip,
    'isDefault': isDefault,
  };
}
