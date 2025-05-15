import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:covoiturage_mobile/core/providers/user_role_provider.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';
import 'package:covoiturage_mobile/features/search/screens/search_results_screen.dart';
import 'package:covoiturage_mobile/features/search/screens/publish_ride_screen.dart';

class SearchRideScreen extends StatefulWidget {
  const SearchRideScreen({super.key});

  @override
  State<SearchRideScreen> createState() => _SearchRideScreenState();
}

class _SearchRideScreenState extends State<SearchRideScreen> {
  late GoogleMapController _mapController;
  final TextEditingController _departureController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  final TextEditingController _passengersController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  LatLng? _currentPosition;
  LatLng? _departurePosition;
  LatLng? _destinationPosition;
  Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  final PolylinePoints polylinePoints = PolylinePoints();
  bool _isLoading = true;
  double _currentZoom = 12;

  // App colors
  static const _primaryColor = Color(0xFF008955);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _cardColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _timeController.text = DateFormat('HH:mm').format(DateTime.now());
    _getCurrentLocation();
  }

  @override
  void dispose() {
    _departureController.dispose();
    _destinationController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _passengersController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoading = true);

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _isLoading = false);
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _isLoading = false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _isLoading = false);
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
        _isLoading = false;
      });

      // Set current location as departure if empty
      if (_departureController.text.isEmpty) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          _departureController.text = "${place.name}, ${place.locality}";
          _departurePosition = _currentPosition;
          _updateMarkers();
        }
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _searchLocation(String query, bool isDeparture) async {
    if (query.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        final location = locations.first;
        final latLng = LatLng(location.latitude, location.longitude);

        setState(() {
          if (isDeparture) {
            _departurePosition = latLng;
            _departureController.text = query;
          } else {
            _destinationPosition = latLng;
            _destinationController.text = query;
          }
        });

        _updateMarkers();
        if (_departurePosition != null && _destinationPosition != null) {
          _getPolyline();
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text('Lieu non trouvé: $query')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _updateMarkers() {
    _markers = {};

    if (_departurePosition != null) {
      _markers.add(
        Marker(
          markerId: const MarkerId('departure'),
          position: _departurePosition!,
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueGreen,
          ),
          infoWindow: InfoWindow(
            title: 'Départ',
            snippet: _departureController.text,
          ),
        ),
      );
    }

    if (_destinationPosition != null) {
      _markers.add(
        Marker(
          markerId: const MarkerId('destination'),
          position: _destinationPosition!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(
            title: 'Destination',
            snippet: _destinationController.text,
          ),
        ),
      );
    }

    setState(() {});
  }

  void _getPolyline() async {
    if (_departurePosition == null || _destinationPosition == null) return;

    setState(() {
      _polylines.clear(); // Clear existing polylines
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: [_departurePosition!, _destinationPosition!],
          color: _primaryColor,
          width: 5,
        ),
      );
    });

    // Adjust camera to show the entire route
    LatLngBounds bounds = _boundsFromLatLngList([
      _departurePosition!,
      _destinationPosition!,
    ]);
    _mapController.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
  }

  LatLngBounds _boundsFromLatLngList(List<LatLng> list) {
    double? x0, x1, y0, y1;
    for (LatLng latLng in list) {
      if (x0 == null) {
        x0 = x1 = latLng.latitude;
        y0 = y1 = latLng.longitude;
      } else {
        if (latLng.latitude > x1!) x1 = latLng.latitude;
        if (latLng.latitude < x0) x0 = latLng.latitude;
        if (latLng.longitude > y1!) y1 = latLng.longitude;
        if (latLng.longitude < y0!) y0 = latLng.longitude;
      }
    }
    return LatLngBounds(
      northeast: LatLng(x1!, y1!),
      southwest: LatLng(x0!, y0!),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _timeController.text = picked.format(context);
      });
    }
  }

  void _onCameraMove(CameraPosition position) {
    setState(() {
      _currentZoom = position.zoom;
    });
  }

  Future<void> _showMapDialog(bool isDeparture) async {
    final controller =
        isDeparture ? _departureController : _destinationController;
    final initialText = controller.text;
    final searchController = TextEditingController(text: initialText);
    Set<Marker> dialogMarkers = {};

    await showDialog(
      context: context,
      builder:
          (context) => StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                insetPadding: const EdgeInsets.all(16),
                contentPadding: const EdgeInsets.all(0),
                content: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            hintText:
                                isDeparture
                                    ? 'Rechercher un départ'
                                    : 'Rechercher une destination',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () => Navigator.pop(context),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onSubmitted: (value) async {
                            if (value.isNotEmpty) {
                              try {
                                List<Location> locations =
                                    await locationFromAddress(value);
                                if (locations.isNotEmpty) {
                                  final location = locations.first;
                                  final latLng = LatLng(
                                    location.latitude,
                                    location.longitude,
                                  );
                                  _mapController.animateCamera(
                                    CameraUpdate.newLatLngZoom(latLng, 14),
                                  );

                                  setState(() {
                                    dialogMarkers = {
                                      Marker(
                                        markerId: MarkerId(
                                          isDeparture
                                              ? 'departure'
                                              : 'destination',
                                        ),
                                        position: latLng,
                                        infoWindow: InfoWindow(
                                          title:
                                              isDeparture
                                                  ? 'Départ'
                                                  : 'Destination',
                                          snippet: value,
                                        ),
                                      ),
                                    };
                                  });
                                }
                              } catch (e) {
                                // ignore: use_build_context_synchronously
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Lieu non trouvé'),
                                  ),
                                );
                              }
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target:
                                _currentPosition ??
                                const LatLng(36.8065, 10.1815),
                            zoom: 14,
                          ),
                          markers: dialogMarkers,
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          onMapCreated: (controller) {
                            _mapController = controller;
                          },
                          onTap: (latLng) async {
                            List<Placemark> placemarks =
                                await placemarkFromCoordinates(
                                  latLng.latitude,
                                  latLng.longitude,
                                );

                            if (placemarks.isNotEmpty) {
                              Placemark place = placemarks.first;
                              final address =
                                  "${place.name}, ${place.locality}";

                              setState(() {
                                searchController.text = address;
                                dialogMarkers = {
                                  Marker(
                                    markerId: MarkerId(
                                      isDeparture ? 'departure' : 'destination',
                                    ),
                                    position: latLng,
                                    infoWindow: InfoWindow(
                                      title:
                                          isDeparture
                                              ? 'Départ'
                                              : 'Destination',
                                      snippet: address,
                                    ),
                                  ),
                                };
                              });

                              _mapController.animateCamera(
                                CameraUpdate.newLatLng(latLng),
                              );
                            }
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Annuler'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primaryColor,
                                ),
                                onPressed: () {
                                  if (searchController.text.isNotEmpty) {
                                    controller.text = searchController.text;
                                    Navigator.pop(context);
                                    _searchLocation(
                                      searchController.text,
                                      isDeparture,
                                    );
                                  }
                                },
                                child: const Text('Confirmer'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }

  Widget _buildSearchField(
    TextEditingController controller,
    IconData icon,
    Color iconColor,
    String hintText,
    bool isDeparture,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(10),
        // ignore: deprecated_member_use
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: iconColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: GoogleFonts.poppins(color: _greyTextColor),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
              style: GoogleFonts.poppins(fontSize: 14),
              onSubmitted: (_) => _searchLocation(controller.text, isDeparture),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, size: 18, color: _greyTextColor),
              onPressed: () {
                controller.clear();
                setState(() {
                  if (isDeparture) {
                    _departurePosition = null;
                  } else {
                    _destinationPosition = null;
                  }
                  _markers.clear();
                  _polylines.clear();
                });
              },
            ),
          IconButton(
            icon: Icon(Icons.map, size: 20, color: _primaryColor),
            onPressed: () => _showMapDialog(isDeparture),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Google Map
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
                onMapCreated: (controller) {
                  _mapController = controller;
                  if (_currentPosition != null) {
                    _mapController.animateCamera(
                      CameraUpdate.newLatLngZoom(_currentPosition!, 12),
                    );
                  }
                },
                initialCameraPosition: CameraPosition(
                  target: _currentPosition ?? const LatLng(36.8065, 10.1815),
                  zoom: _currentZoom,
                ),
                markers: _markers,
                polylines: _polylines,
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                compassEnabled: true,
                zoomControlsEnabled: false,
                onCameraMove: _onCameraMove,
                gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                  Factory<OneSequenceGestureRecognizer>(
                    () => EagerGestureRecognizer(),
                  ),
                },
              ),

          // Back button
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          // Zoom controls
          Positioned(
            right: 16,
            bottom: 220,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoomIn',
                  mini: true,
                  onPressed: () {
                    _mapController.animateCamera(CameraUpdate.zoomIn());
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.add, color: _primaryColor),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'zoomOut',
                  mini: true,
                  onPressed: () {
                    _mapController.animateCamera(CameraUpdate.zoomOut());
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.remove, color: _primaryColor),
                ),
              ],
            ),
          ),

          // Current location button
          Positioned(
            right: 16,
            bottom: 160,
            child: FloatingActionButton(
              heroTag: 'myLocation',
              mini: true,
              backgroundColor: Colors.white,
              onPressed: () {
                if (_currentPosition != null) {
                  _mapController.animateCamera(
                    CameraUpdate.newLatLngZoom(_currentPosition!, 15),
                  );
                }
              },
              child: const Icon(Icons.my_location, color: _primaryColor),
            ),
          ),

          // Search form at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle bar
                  Container(
                    margin: const EdgeInsets.only(top: 12, bottom: 8),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        // Departure and Destination fields
                        _buildSearchField(
                          _departureController,
                          Icons.my_location,
                          _primaryColor,
                          "Départ",
                          true,
                        ),
                        const SizedBox(height: 12),
                        _buildSearchField(
                          _destinationController,
                          Icons.location_on_outlined,
                          Colors.red,
                          "Destination",
                          false,
                        ),
                        const SizedBox(height: 12),
                        // Date and Time in one row
                        Row(
                          children: [
                            Expanded(child: _buildDateField()),
                            const SizedBox(width: 8),
                            Expanded(child: _buildTimeField()),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Places and Price in another row (only for conductors)
                        Consumer<UserRoleProvider>(
                          builder: (context, userRoleProvider, child) {
                            if (userRoleProvider.currentRole ==
                                UserRole.conducteur) {
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(child: _buildPassengersField()),
                                      const SizedBox(width: 8),
                                      Expanded(child: _buildPriceField()),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              );
                            }
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildPassengersField(),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        // Search button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              // Validate fields
                              if (_departureController.text.isEmpty ||
                                  _destinationController.text.isEmpty ||
                                  _dateController.text.isEmpty ||
                                  _timeController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Veuillez remplir tous les champs obligatoires',
                                    ),
                                  ),
                                );
                                return;
                              }

                              final userRole =
                                  context.read<UserRoleProvider>().currentRole;
                              if (userRole == UserRole.conducteur) {
                                if (_departurePosition != null &&
                                    _destinationPosition != null) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (context) => PublishRideScreen(
                                            initialDeparture:
                                                _departureController.text,
                                            initialDestination:
                                                _destinationController.text,
                                            initialDate: _dateController.text,
                                            initialTime: _timeController.text,
                                            initialSeats:
                                                _passengersController.text,
                                            initialPrice: _priceController.text,
                                            departurePosition:
                                                _departurePosition!,
                                            destinationPosition:
                                                _destinationPosition!,
                                          ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Please select both departure and destination locations',
                                      ),
                                    ),
                                  );
                                }
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => SearchResultsScreen(
                                          departure: _departureController.text,
                                          destination:
                                              _destinationController.text,
                                          date: _dateController.text,
                                          time: _timeController.text,
                                        ),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              context.watch<UserRoleProvider>().currentRole ==
                                      UserRole.conducteur
                                  ? "Publier"
                                  : "Rechercher",
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField() {
    return TextField(
      controller: _dateController,
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Date',
        prefixIcon: const Icon(
          Icons.calendar_today,
          size: 20,
          color: _primaryColor,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _primaryColor),
        ),
      ),
      onTap: () => _selectDate(context),
    );
  }

  Widget _buildTimeField() {
    return TextField(
      controller: _timeController,
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Heure',
        prefixIcon: const Icon(
          Icons.access_time,
          size: 20,
          color: _primaryColor,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _primaryColor),
        ),
      ),
      onTap: () => _selectTime(context),
    );
  }

  Widget _buildPassengersField() {
    return TextField(
      controller: _passengersController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: 'Passagers',
        prefixIcon: const Icon(Icons.person, size: 20, color: _primaryColor),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _primaryColor),
        ),
      ),
    );
  }

  Widget _buildPriceField() {
    return TextField(
      controller: _priceController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: 'Prix',
        prefixIcon: const Icon(
          Icons.attach_money,
          size: 20,
          color: _primaryColor,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // ignore: deprecated_member_use
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _primaryColor),
        ),
      ),
    );
  }
}
