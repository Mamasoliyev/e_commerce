import 'package:e_commerce/features/home/domain/entities/banner.dart';
import 'package:e_commerce/features/home/domain/entities/category.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';
import 'package:equatable/equatable.dart';

abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Product> products;
  final List<Category> categories;
  final List<BannerEntity> banners;

  HomeLoaded({
    required this.products,
    required this.categories,
    required this.banners,
  });

  @override
  List<Object?> get props => [products, categories, banners];
}

class HomeError extends HomeState {
  final String message;

  HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
