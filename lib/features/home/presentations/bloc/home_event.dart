import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadHomeData extends HomeEvent {}

class LoadProducts extends HomeEvent {}

class LoadCategories extends HomeEvent {}

class LoadBanners extends HomeEvent {}
