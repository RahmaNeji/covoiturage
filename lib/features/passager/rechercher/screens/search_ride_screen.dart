import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:covoiturage_mobile/core/controllers/user_role_controller.dart';
import 'package:covoiturage_mobile/core/enums/user_role.dart';
import 'package:covoiturage_mobile/features/passager/rechercher/screens/search_results_screen.dart';
import 'package:covoiturage_mobile/features/conducteur/planifier/screens/publish_ride_screen.dart';

class SearchRideController extends GetxController {
  // Controllers
  final departureController = TextEditingController();
  final destinationController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();
  final passengersController = TextEditingController();
  final priceController = TextEditingController();

  // Map related
  late GoogleMapController mapController;
  final markers = <Marker>{}.obs;
  final polylines = <Polyline>{}.obs;
  final currentPosition = Rx<LatLng?>(null);
  final departurePosition = Rx<LatLng?>(null);
  final destinationPosition = Rx<LatLng?>(null);
  final currentZoom = 12.0.obs;
  final isLoading = true.obs;

  final PolylinePoints polylinePoints = PolylinePoints();

  // App colors
  static const primaryColor = Color(0xFF008955);
  static const greyTextColor = Color(0xFF9FA5C0);
  static const cardColor = Colors.white;

  @override
  void onInit() {
    super.onInit();
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('HH:mm').format(DateTime.now());
    getCurrentLocation();
  }

  @override
  void onClose() {
    departureController.dispose();
    destinationController.dispose();
    dateController.dispose();
    timeController.dispose();
    passengersController.dispose();
    priceController.dispose();
    super.onClose();
  }

  Future<void> getCurrentLocation() async {
    isLoading.value = true;

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLoading.value = false;
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLoading.value = false;
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      isLoading.value = false;
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition();
      currentPosition.value = LatLng(position.latitude, position.longitude);
      isLoading.value = false;

      if (departureController.text.isEmpty) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          departureController.text = "${place.name}, ${place.locality}";
          departurePosition.value = currentPosition.value;
          updateMarkers();
        }
      }
    } catch (e) {
      isLoading.value = false;
    }
  }

  Future<void> searchLocation(String query, bool isDeparture) async {
    if (query.isEmpty) return;

    isLoading.value = true;

    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        final location = locations.first;
        final latLng = LatLng(location.latitude, location.longitude);

        if (isDeparture) {
          departurePosition.value = latLng;
          departureController.text = query;
        } else {
          destinationPosition.value = latLng;
          destinationController.text = query;
        }

        updateMarkers();
        if (departurePosition.value != null && destinationPosition.value != null) {
          getPolyline();
        }
      }
    } catch (e) {
      Get.snackbar('Erreur', 'Lieu non trouvé: $query');
    } finally {
      isLoading.value = false;
    }
  }

  void updateMarkers() {
    markers.clear();

    if (departurePosition.value != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('departure'),
          position: departurePosition.value!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          infoWindow: InfoWindow(
            title: 'Départ',
            snippet: departureController.text,
          ),
        ),
      );
    }

    if (destinationPosition.value != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('destination'),
          position: destinationPosition.value!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          infoWindow: InfoWindow(
            title: 'Destination',
            snippet: destinationController.text,
          ),
        ),
      );
    }
  }

  void getPolyline() async {
    if (departurePosition.value == null || destinationPosition.value == null) return;

    polylines.clear();
    polylines.add(
      Polyline(
        polylineId: const PolylineId('route'),
        points: [departurePosition.value!, destinationPosition.value!],
        color: primaryColor,
        width: 5,
      ),
    );

    LatLngBounds bounds = boundsFromLatLngList([
      departurePosition.value!,
      destinationPosition.value!,
    ]);
    mapController.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
  }

  LatLngBounds boundsFromLatLngList(List<LatLng> list) {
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

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null) {
      dateController.text = DateFormat('dd/MM/yyyy').format(picked);
    }
  }

  Future<void> selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      timeController.text = picked.format(Get.context!);
    }
  }

  void onCameraMove(CameraPosition position) {
    currentZoom.value = position.zoom;
  }

  Future<void> showMapDialog(bool isDeparture) async {
    final controller = isDeparture ? departureController : destinationController;
    final initialText = controller.text;
    final searchController = TextEditingController(text: initialText);
    final dialogMarkers = <Marker>{}.obs;

    await Get.dialog(
      StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            insetPadding: const EdgeInsets.all(16),
            contentPadding: const EdgeInsets.all(0),
            content: SizedBox(
              width: Get.width,
              height: Get.height * 0.7,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: isDeparture ? 'Rechercher un départ' : 'Rechercher une destination',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Get.back(),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onSubmitted: (value) async {
                        if (value.isNotEmpty) {
                          try {
                            List<Location> locations = await locationFromAddress(value);
                            if (locations.isNotEmpty) {
                              final location = locations.first;
                              final latLng = LatLng(location.latitude, location.longitude);
                              mapController.animateCamera(CameraUpdate.newLatLngZoom(latLng, 14));

                              dialogMarkers.add(
                                Marker(
                                  markerId: MarkerId(isDeparture ? 'departure' : 'destination'),
                                  position: latLng,
                                  infoWindow: InfoWindow(
                                    title: isDeparture ? 'Départ' : 'Destination',
                                    snippet: value,
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            Get.snackbar('Erreur', 'Lieu non trouvé');
                          }
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: currentPosition.value ?? const LatLng(36.8065, 10.1815),
                        zoom: 14,
                      ),
                      markers: dialogMarkers.toSet(),
                      myLocationEnabled: true,
                      myLocationButtonEnabled: true,
                      onMapCreated: (controller) {
                        mapController = controller;
                      },
                      onTap: (latLng) async {
                        List<Placemark> placemarks = await placemarkFromCoordinates(
                          latLng.latitude,
                          latLng.longitude,
                        );

                        if (placemarks.isNotEmpty) {
                          Placemark place = placemarks.first;
                          final address = "${place.name}, ${place.locality}";

                          searchController.text = address;
                          dialogMarkers.add(
                            Marker(
                              markerId: MarkerId(isDeparture ? 'departure' : 'destination'),
                              position: latLng,
                              infoWindow: InfoWindow(
                                title: isDeparture ? 'Départ' : 'Destination',
                                snippet: address,
                              ),
                            ),
                          );

                          mapController.animateCamera(CameraUpdate.newLatLng(latLng));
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
                            onPressed: () => Get.back(),
                            child: const Text('Annuler'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                            ),
                            onPressed: () {
                              if (searchController.text.isNotEmpty) {
                                controller.text = searchController.text;
                                Get.back();
                                searchLocation(searchController.text, isDeparture);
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

  void handleSearch() {
    if (departureController.text.isEmpty ||
        destinationController.text.isEmpty ||
        dateController.text.isEmpty ||
        timeController.text.isEmpty) {
      Get.snackbar('Erreur', 'Veuillez remplir tous les champs obligatoires');
      return;
    }

    final userRole = Get.find<UserRoleController>().currentRole;
    if (userRole == UserRole.conducteur) {
      if (departurePosition.value != null && destinationPosition.value != null) {
        Get.to(
          () => PublishRideScreen(
            initialDeparture: departureController.text,
            initialDestination: destinationController.text,
            initialDate: dateController.text,
            initialTime: timeController.text,
            initialSeats: passengersController.text,
            initialPrice: priceController.text,
            departurePosition: departurePosition.value!,
            destinationPosition: destinationPosition.value!,
          ),
        );
      } else {
        Get.snackbar('Erreur', 'Veuillez sélectionner les lieux de départ et de destination');
      }
    } else {
      Get.to(
        () => SearchResultsScreen(
          departure: departureController.text,
          destination: destinationController.text,
          date: dateController.text,
          time: timeController.text,
        ),
      );
    }
  }
}

class SearchRideScreen extends StatelessWidget {
  SearchRideScreen({super.key});

  final controller = Get.put(SearchRideController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => Stack(
        children: [
          controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : GoogleMap(
                onMapCreated: (controller) {
                  this.controller.mapController = controller;
                  if (this.controller.currentPosition.value != null) {
                    this.controller.mapController.animateCamera(
                      CameraUpdate.newLatLngZoom(this.controller.currentPosition.value!, 12),
                    );
                  }
                },
                initialCameraPosition: CameraPosition(
                  target: controller.currentPosition.value ?? const LatLng(36.8065, 10.1815),
                  zoom: controller.currentZoom.value,
                ),
                markers: controller.markers.toSet(),
                polylines: controller.polylines.toSet(),
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                compassEnabled: true,
                zoomControlsEnabled: false,
                onCameraMove: controller.onCameraMove,
                gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
                  Factory<OneSequenceGestureRecognizer>(
                    () => EagerGestureRecognizer(),
                  ),
                },
              ),

          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Get.back(),
              ),
            ),
          ),

          Positioned(
            right: 16,
            bottom: 220,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoomIn',
                  mini: true,
                  onPressed: () {
                    controller.mapController.animateCamera(CameraUpdate.zoomIn());
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.add, color: SearchRideController.primaryColor),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'zoomOut',
                  mini: true,
                  onPressed: () {
                    controller.mapController.animateCamera(CameraUpdate.zoomOut());
                  },
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.remove, color: SearchRideController.primaryColor),
                ),
              ],
            ),
          ),

          Positioned(
            right: 16,
            bottom: 160,
            child: FloatingActionButton(
              heroTag: 'myLocation',
              mini: true,
              backgroundColor: Colors.white,
              onPressed: () {
                if (controller.currentPosition.value != null) {
                  controller.mapController.animateCamera(
                    CameraUpdate.newLatLngZoom(controller.currentPosition.value!, 15),
                  );
                }
              },
              child: const Icon(Icons.my_location, color: SearchRideController.primaryColor),
            ),
          ),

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
                        _buildSearchField(
                          controller.departureController,
                          Icons.my_location,
                          SearchRideController.primaryColor,
                          "Départ",
                          true,
                        ),
                        const SizedBox(height: 12),
                        _buildSearchField(
                          controller.destinationController,
                          Icons.location_on_outlined,
                          Colors.red,
                          "Destination",
                          false,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(child: _buildDateField()),
                            const SizedBox(width: 8),
                            Expanded(child: _buildTimeField()),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Obx(() {
                          final userRole = Get.find<UserRoleController>().currentRole;
                          if (userRole == UserRole.conducteur) {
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
                        }),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: SearchRideController.primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: controller.handleSearch,
                            child: Obx(() {
                              final userRole = Get.find<UserRoleController>().currentRole;
                              return Text(
                                userRole == UserRole.conducteur ? "Publier" : "Rechercher",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              );
                            }),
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
      )),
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
        color: SearchRideController.cardColor,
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
                hintStyle: GoogleFonts.poppins(color: SearchRideController.greyTextColor),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
              style: GoogleFonts.poppins(fontSize: 14),
              onSubmitted: (_) => this.controller.searchLocation(controller.text, isDeparture),
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close, size: 18, color: SearchRideController.greyTextColor),
              onPressed: () {
                controller.clear();
                if (isDeparture) {
                  this.controller.departurePosition.value = null;
                } else {
                  this.controller.destinationPosition.value = null;
                }
                this.controller.markers.clear();
                this.controller.polylines.clear();
              },
            ),
          IconButton(
            icon: Icon(Icons.map, size: 20, color: SearchRideController.primaryColor),
            onPressed: () => this.controller.showMapDialog(isDeparture),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField() {
    return TextField(
      controller: controller.dateController,
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Date',
        prefixIcon: const Icon(
          Icons.calendar_today,
          size: 20,
          color: SearchRideController.primaryColor,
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
          borderSide: const BorderSide(color: SearchRideController.primaryColor),
        ),
      ),
      onTap: () => controller.selectDate(),
    );
  }

  Widget _buildTimeField() {
    return TextField(
      controller: controller.timeController,
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Heure',
        prefixIcon: const Icon(
          Icons.access_time,
          size: 20,
          color: SearchRideController.primaryColor,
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
          borderSide: const BorderSide(color: SearchRideController.primaryColor),
        ),
      ),
      onTap: () => controller.selectTime(),
    );
  }

  Widget _buildPassengersField() {
    return TextField(
      controller: controller.passengersController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: 'Passagers',
        prefixIcon: const Icon(Icons.person, size: 20, color: SearchRideController.primaryColor),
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
          borderSide: const BorderSide(color: SearchRideController.primaryColor),
        ),
      ),
    );
  }

  Widget _buildPriceField() {
    return TextField(
      controller: controller.priceController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: 'Prix',
        prefixIcon: const Icon(
          Icons.attach_money,
          size: 20,
          color: SearchRideController.primaryColor,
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
          borderSide: const BorderSide(color: SearchRideController.primaryColor),
        ),
      ),
    );
  }
}