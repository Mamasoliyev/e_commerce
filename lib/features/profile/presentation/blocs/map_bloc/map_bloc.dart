import 'package:bloc/bloc.dart';
import 'package:e_commerce/features/profile/presentation/pages/map_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final MapRepository mapRepository;
  final List<String> _history = [];

  MapBloc(this.mapRepository) : super(MapInitial()) {
    on<GetCurrentLocationEvent>(_onGetCurrentLocation);
    on<SearchAddressEvent>(_onSearchAddress);
    on<SelectLocationEvent>(_onSelectLocation);
    on<LoadSearchHistoryEvent>(_onLoadSearchHistory);
    on<ClearSearchHistoryEvent>(_onClearSearchHistory);
  }

  Future<void> _onGetCurrentLocation(
    GetCurrentLocationEvent event,
    Emitter<MapState> emit,
  ) async {
    emit(MapLoading());
    try {
      final position = await mapRepository.getCurrentLocation();
      emit(
        MapLoaded(
          position: position,
          markers: {
            Marker(
              markerId: const MarkerId('current'),
              position: position,
              infoWindow: const InfoWindow(title: 'Sizning joylashuvingiz'),
            ),
          },
          searchHistory: List.unmodifiable(_history),
        ),
      );
    } catch (e) {
      emit(MapError(e.toString()));
    }
  }

  Future<void> _onSearchAddress(
    SearchAddressEvent event,
    Emitter<MapState> emit,
  ) async {
    emit(MapLoading());
    try {
      final results = await mapRepository.searchAddress(event.query);
      if (results.isEmpty) {
        emit(MapError("Manzil topilmadi"));
      } else {
        final searchPos = results.first;

        final q = event.query.trim();
        _history.removeWhere((h) => h.toLowerCase() == q.toLowerCase());
        _history.insert(0, q);
        if (_history.length > 10) _history.removeLast();
        await mapRepository.saveSearchHistory(_history);

        LatLng currentPos;
        if (state is MapLoaded) {
          currentPos = (state as MapLoaded).position;
        } else {
          currentPos = await mapRepository.getCurrentLocation();
        }

        final newMarkers = <Marker>{
          Marker(
            markerId: const MarkerId('current'),
            position: currentPos,
            infoWindow: const InfoWindow(title: 'Sizning joylashuvingiz'),
          ),
          Marker(
            markerId: const MarkerId('search'),
            position: searchPos,
            infoWindow: InfoWindow(title: event.query),
          ),
        };

        emit(
          MapLoaded(
            position: searchPos,
            markers: newMarkers,
            searchHistory: List.unmodifiable(_history),
          ),
        );
      }
    } catch (e) {
      emit(MapError(e.toString()));
    }
  }

  Future<void> _onSelectLocation(
    SelectLocationEvent event,
    Emitter<MapState> emit,
  ) async {
    LatLng currentPos;
    Set<Marker> newMarkers = {};

    if (state is MapLoaded) {
      final prev = state as MapLoaded;
      currentPos = prev.markers
          .firstWhere(
            (m) => m.markerId.value == 'current',
            orElse: () => Marker(
              markerId: const MarkerId('current'),
              position: prev.position,
            ),
          )
          .position;
      newMarkers = Set<Marker>.from(prev.markers);
    } else {
      currentPos = await mapRepository.getCurrentLocation();
      newMarkers = {
        Marker(
          markerId: const MarkerId('current'),
          position: currentPos,
          infoWindow: const InfoWindow(title: 'Sizning joylashuvingiz'),
        ),
      };
    }

    newMarkers.removeWhere((m) => m.markerId.value == 'selected');
    newMarkers.add(
      Marker(
        markerId: const MarkerId('selected'),
        position: event.position,
        infoWindow: const InfoWindow(title: 'Tanlangan joy'),
      ),
    );

    emit(
      MapLoaded(
        position: event.position,
        markers: newMarkers,
        searchHistory: List.unmodifiable(_history),
      ),
    );
  }

  Future<void> _onLoadSearchHistory(
    LoadSearchHistoryEvent event,
    Emitter<MapState> emit,
  ) async {
    try {
      final saved = await mapRepository.loadSearchHistory();
      _history
        ..clear()
        ..addAll(saved);
      if (state is MapLoaded) {
        final prev = state as MapLoaded;
        emit(prev.copyWith(searchHistory: List.unmodifiable(_history)));
      } else {
        emit(MapInitial());
      }
    } catch (e) {}
  }

  Future<void> _onClearSearchHistory(
    ClearSearchHistoryEvent event,
    Emitter<MapState> emit,
  ) async {
    await mapRepository.clearSearchHistory();
    _history.clear();
    if (state is MapLoaded) {
      emit(
        (state as MapLoaded).copyWith(
          searchHistory: List.unmodifiable(_history),
        ),
      );
    } else {
      emit(MapInitial());
    }
  }
}
