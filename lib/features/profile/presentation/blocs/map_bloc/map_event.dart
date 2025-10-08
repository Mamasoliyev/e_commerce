part of 'map_bloc.dart';

abstract class MapEvent extends Equatable {
  const MapEvent();

  @override
  List<Object?> get props => [];
}

class GetCurrentLocationEvent extends MapEvent {}

class SearchAddressEvent extends MapEvent {
  final String query;
  const SearchAddressEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class SelectLocationEvent extends MapEvent {
  final LatLng position;
  const SelectLocationEvent(this.position);

  @override
  List<Object?> get props => [position];
}

class LoadSearchHistoryEvent extends MapEvent {}

class ClearSearchHistoryEvent extends MapEvent {}
