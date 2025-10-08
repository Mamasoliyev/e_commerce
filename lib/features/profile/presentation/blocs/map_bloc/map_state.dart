part of 'map_bloc.dart';

abstract class MapState extends Equatable {
  const MapState();

  @override
  List<Object?> get props => [];
}

class MapInitial extends MapState {}

class MapLoading extends MapState {}

class MapLoaded extends MapState {
  final LatLng position;
  final Set<Marker> markers;
  final List<String> searchHistory;

  const MapLoaded({
    required this.position,
    required this.markers,
    this.searchHistory = const [],
  });

  MapLoaded copyWith({
    LatLng? position,
    Set<Marker>? markers,
    List<String>? searchHistory,
  }) {
    return MapLoaded(
      position: position ?? this.position,
      markers: markers ?? this.markers,
      searchHistory: searchHistory ?? this.searchHistory,
    );
  }

  @override
  List<Object?> get props => [position, markers, searchHistory];
}

class MapError extends MapState {
  final String message;
  const MapError(this.message);

  @override
  List<Object?> get props => [message];
}
