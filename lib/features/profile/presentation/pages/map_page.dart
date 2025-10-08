import 'package:e_commerce/features/profile/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart'
    hide PermissionStatus;
import 'map_repository.dart';

class MapViewPage extends StatefulWidget {
  const MapViewPage({super.key});

  @override
  State<MapViewPage> createState() => _MapViewPageState();
}

class _MapViewPageState extends State<MapViewPage> {
  GoogleMapController? _controller;
  final TextEditingController _searchController = TextEditingController();

  MapType _currentMapType = MapType.normal;
  late final MapBloc _mapBloc;
  bool _showHistory = false;
  Future<void> requestLocationPermission() async {
    var status = await Permission.location.request();
    if (status.isGranted) {
      print("Location permission granted");
    } else {
      print("Location permission denied");
    }
  }

  Future<void> _requestLocationPermission() async {
    final location = Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        print("❌ GPS yoqilmagan");
        return;
      }
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        print("❌ Foydalanuvchi ruxsat bermadi");
        return;
      }
    }

    // ✅ Endi ruxsat berilgan – joylashuvni olish mumkin
    _mapBloc.add(GetCurrentLocationEvent());
  }


  @override
  void initState() {
    super.initState();
    _mapBloc = MapBloc(MapRepository());
    _requestLocationPermission();
    _mapBloc.add(LoadSearchHistoryEvent());
  }

  // @override
  // void initState() {
  //   super.initState();
  //   requestLocationPermission();
  //   _requestLocationPermission();
  //   _mapBloc = MapBloc(MapRepository());
  //   _mapBloc.add(LoadSearchHistoryEvent());
  //   _mapBloc.add(GetCurrentLocationEvent());
  // }

  @override
  void dispose() {
    _controller?.dispose();
    _searchController.dispose();
    _mapBloc.close();
    super.dispose();
  }

  void _performSearch(String query) {
    final q = query.trim();
    if (q.isEmpty) return;
    _mapBloc.add(SearchAddressEvent(q));
    FocusScope.of(context).unfocus();
    setState(() => _showHistory = false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MapBloc>.value(
      value: _mapBloc,
      child: BlocConsumer<MapBloc, MapState>(
        listener: (context, state) {
          if (state is MapLoaded && _controller != null) {
            _controller!.animateCamera(CameraUpdate.newLatLng(state.position));
          }
          if (state is MapError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Google Map'),
            ),
            body: Column(
              children: [
                // 🔍 Search bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(11),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            textInputAction: TextInputAction.search,
                            onSubmitted: _performSearch,
                            onTap: () => setState(() => _showHistory = true),
                            decoration: const InputDecoration(
                              hintText: "Manzil qidirish...",
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 11,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: () =>
                              _performSearch(_searchController.text),
                        ),
                      ],
                    ),
                  ),
                ),
                if (state is MapLoaded &&
                    state.searchHistory.isNotEmpty &&
                    _showHistory)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              const Text(
                                'So‘nggi qidiruvlar',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: () {
                                  context.read<MapBloc>().add(
                                    ClearSearchHistoryEvent(),
                                  );
                                },
                                child: const Text('Tozalash'),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 200),
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: state.searchHistory.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final item = state.searchHistory[index];
                              return ListTile(
                                dense: true,
                                title: Text(item),
                                leading: const Icon(Icons.history),
                                onTap: () {
                                  _searchController.text = item;
                                  _performSearch(item);
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: Stack(
                    children: [
                      if (state is MapLoading)
                        const Center(child: CircularProgressIndicator())
                      else if (state is MapLoaded)
                        GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: state.position,
                            zoom: 14,
                          ),
                          onMapCreated: (controller) =>
                              _controller = controller,
                          markers: state.markers,
                          mapType: _currentMapType,
                          onTap: (pos) {
                            context.read<MapBloc>().add(
                              SelectLocationEvent(pos),
                            );
                            setState(() => _showHistory = false);
                          },
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                        )
                      else
                        const SizedBox(),
                      Positioned(
                        bottom: 110,
                        right: 6,
                        child: FloatingActionButton(
                          backgroundColor: Colors.white,
                          onPressed: () {
                            setState(() {
                              _currentMapType =
                                  _currentMapType == MapType.normal
                                  ? MapType.satellite
                                  : MapType.normal;
                            });
                          },
                          child: Icon(
                            _currentMapType == MapType.normal
                                ? Icons.satellite_alt_outlined
                                : Icons.map_outlined,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
