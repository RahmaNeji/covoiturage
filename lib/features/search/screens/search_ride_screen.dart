import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class SearchRideScreen extends StatefulWidget {
  const SearchRideScreen({super.key});

  @override
  State<SearchRideScreen> createState() => _SearchRideScreenState();
}

class _SearchRideScreenState extends State<SearchRideScreen> {
  final _departureController = TextEditingController();
  final _destinationController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _acController = ValueNotifier<bool>(true);
  final _smokingController = ValueNotifier<bool>(false);
  final _animalsController = ValueNotifier<bool>(false);
  final _luggageController = ValueNotifier<bool>(true);

  // Variables pour Google Maps
  late GoogleMapController mapController;
  final LatLng _initialPosition = const LatLng(
    36.8065,
    10.1815,
  ); // Tunis par défaut
  final Set<Marker> _markers = {};
  Position? _currentPosition;
  bool _showMap = false;
  bool _isLoading = false;

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _textColor = Color(0xFF2E3E5C);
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
    _acController.dispose();
    _smokingController.dispose();
    _animalsController.dispose();
    _luggageController.dispose();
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
        _currentPosition = position;
        _isLoading = false;
      });

      if (_departureController.text.isEmpty) {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          _departureController.text = "${place.name}, ${place.locality}";
        }
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _searchPlace(bool isDeparture) async {
    final text =
        isDeparture ? _departureController.text : _destinationController.text;

    if (text.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      List<Location> locations = await locationFromAddress(text);
      if (locations.isNotEmpty) {
        final location = locations.first;
        final latLng = LatLng(location.latitude, location.longitude);

        setState(() {
          _markers.clear();
          _markers.add(
            Marker(
              markerId: MarkerId(isDeparture ? 'departure' : 'destination'),
              position: latLng,
              infoWindow: InfoWindow(
                title: isDeparture ? 'Départ' : 'Destination',
                snippet: text,
              ),
            ),
          );

          mapController.animateCamera(CameraUpdate.newLatLngZoom(latLng, 14));
          _showMap = true;
        });
      }
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text('Lieu non trouvé: $text')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Widget _buildSearchField(
    TextEditingController controller,
    IconData icon,
    Color iconColor,
    String hintText,
    bool isDeparture,
  ) {
    return Row(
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
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
            style: GoogleFonts.poppins(fontSize: 14),
            onSubmitted: (_) => _searchPlace(isDeparture),
          ),
        ),
        if (controller.text.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: _greyTextColor),
            onPressed: () {
              controller.clear();
              setState(() {});
            },
          ),
        IconButton(
          icon: Icon(Icons.map, size: 20, color: _primaryColor),
          onPressed: () => _showMapDialog(isDeparture),
        ),
      ],
    );
  }

  Future<void> _showMapDialog(bool isDeparture) async {
    final controller =
        isDeparture ? _departureController : _destinationController;
    final initialText = controller.text;
    final searchController = TextEditingController(text: initialText);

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
                                  mapController.animateCamera(
                                    CameraUpdate.newLatLngZoom(latLng, 14),
                                  );

                                  setState(() {
                                    _markers.clear();
                                    _markers.add(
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
                                    );
                                  });
                                }
                              } catch (e) {
                                // ignore: use_build_context_synchronously
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Lieu non trouvé')),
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
                                _currentPosition != null
                                    ? LatLng(
                                      _currentPosition!.latitude,
                                      _currentPosition!.longitude,
                                    )
                                    : _initialPosition,
                            zoom: 14,
                          ),
                          markers: _markers,
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          onMapCreated: (controller) {
                            mapController = controller;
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
                                _markers.clear();
                                _markers.add(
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
                                );
                              });

                              mapController.animateCamera(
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
                                    _searchPlace(isDeparture);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppbar(title: "Recherche", actions: []),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchBar(),
                const SizedBox(height: 20),
                if (_showMap) _buildMapPreview(),
                if (_showMap) const SizedBox(height: 20),
                _buildQuickAccessButtons(),
                const SizedBox(height: 20),
                _buildPopularDestinations(),
                const SizedBox(height: 20),
                _buildRecentRides(),
              ],
            ),
          ),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  Widget _buildMapPreview() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(
            target:
                _markers.isNotEmpty
                    ? _markers.first.position
                    : (_currentPosition != null
                        ? LatLng(
                          _currentPosition!.latitude,
                          _currentPosition!.longitude,
                        )
                        : _initialPosition),
            zoom: 12,
          ),
          markers: _markers,
          myLocationEnabled: true,
          zoomControlsEnabled: false,
          onMapCreated: (controller) {
            mapController = controller;
          },
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: _buildSearchField(
              _departureController,
              Icons.my_location,
              _primaryColor,
              "Départ",
              true,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: _buildSearchField(
              _destinationController,
              Icons.location_on_outlined,
              Colors.red,
              "Destination",
              false,
            ),
          ),
          const Divider(height: 1, thickness: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: _greyTextColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.calendar_today_outlined,
                    color: _greyTextColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Text(
                      _dateController.text,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: _textColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: _greyTextColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.access_time,
                    color: _greyTextColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _selectTime(context),
                    child: Text(
                      _timeController.text,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: _textColor,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: _primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: _primaryColor,
                      size: 20,
                    ),
                  ),
                  onPressed: () => _showFilters(),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: _primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            child: Center(
              child: Text(
                "Rechercher un trajet",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Accès rapide",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildQuickAccessButton(
              icon: Icons.work_outline,
              label: "Travail",
              color: Colors.blue,
              isActive: true,
            ),
            _buildQuickAccessButton(
              icon: Icons.school_outlined,
              label: "Université",
              color: Colors.purple,
            ),
            _buildQuickAccessButton(
              icon: Icons.home_outlined,
              label: "Maison",
              color: Colors.orange,
            ),
            _buildQuickAccessButton(
              icon: Icons.favorite_outline,
              label: "Favoris",
              color: Colors.red,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAccessButton({
    required IconData icon,
    required String label,
    required Color color,
    bool isActive = false,
  }) {
    return GestureDetector(
      onTap: () {
        // Action when button is tapped
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: isActive ? color.withOpacity(0.2) : color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: isActive ? Border.all(color: color, width: 2) : null,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: _textColor,
              fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularDestinations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Destinations populaires",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "Voir tout",
                style: GoogleFonts.poppins(
                  color: _primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildDestinationCard(
                city: "Tunis",
                image:
                    "https://images.unsplash.com/photo-1581539250439-c96689b516dd",
                rides: "124 trajets",
                isPopular: true,
              ),
              _buildDestinationCard(
                city: "Sousse",
                image:
                    "https://images.unsplash.com/photo-1604357209793-fca5dca89f4c",
                rides: "89 trajets",
              ),
              _buildDestinationCard(
                city: "Sfax",
                image:
                    "https://images.unsplash.com/photo-1601584115197-04ecc0da31d8",
                rides: "76 trajets",
              ),
              _buildDestinationCard(
                city: "Djerba",
                image:
                    "https://images.unsplash.com/photo-1571896349842-33c89424de2d",
                rides: "52 trajets",
                isPopular: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDestinationCard({
    required String city,
    required String image,
    required String rides,
    bool isPopular = false,
  }) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                // ignore: deprecated_member_use
                colors: [Colors.black.withOpacity(0.7), Colors.transparent],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    city,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    rides,
                    style: GoogleFonts.poppins(
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isPopular)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      "Populaire",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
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

  Widget _buildRecentRides() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Trajets récents",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "Voir tout",
                style: GoogleFonts.poppins(
                  color: _primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 3,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) => _buildRideCard(index),
        ),
      ],
    );
  }

  Widget _buildRideCard(int index) {
    final List<Map<String, dynamic>> rides = [
      {
        "from": "Tunis",
        "to": "Sousse",
        "date": "Aujourd'hui, 08:30",
        "price": "12 TND",
        "seats": "3 places",
        "driver": "Ahmed",
        "rating": "4.8",
        "car": "Peugeot 208",
        "time": "1h 30min",
      },
      {
        "from": "Sfax",
        "to": "Tunis",
        "date": "Hier, 16:45",
        "price": "18 TND",
        "seats": "2 places",
        "driver": "Mohamed",
        "rating": "4.5",
        "car": "Renault Clio",
        "time": "2h 15min",
      },
      {
        "from": "Nabeul",
        "to": "Hammamet",
        "date": "12 juin, 10:15",
        "price": "8 TND",
        "seats": "4 places",
        "driver": "Ali",
        "rating": "4.9",
        "car": "Hyundai i20",
        "time": "45min",
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.my_location, color: _primaryColor, size: 16),
              const SizedBox(width: 8),
              Text(
                rides[index]["from"],
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 16, color: _greyTextColor),
              const SizedBox(width: 8),
              const Icon(
                Icons.location_on_outlined,
                color: Colors.red,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                rides[index]["to"],
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 16,
                    color: _greyTextColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    rides[index]["date"],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _greyTextColor,
                    ),
                  ),
                ],
              ),
              Text(
                rides[index]["price"],
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.person_outline,
                    size: 16,
                    color: _greyTextColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    rides[index]["seats"],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _greyTextColor,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(
                    Icons.directions_car,
                    size: 16,
                    color: _greyTextColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    rides[index]["car"],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _greyTextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: NetworkImage(
                      'https://randomuser.me/api/portraits/men/${index + 30}.jpg',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Conducteur: ${rides[index]["driver"]}",
                    style: GoogleFonts.poppins(fontSize: 12, color: _textColor),
                  ),
                  const SizedBox(width: 5),
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  Text(
                    rides[index]["rating"],
                    style: GoogleFonts.poppins(fontSize: 12, color: _textColor),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Réserver",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _primaryColor,
              onPrimary: Colors.white,
              onSurface: _textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: _primaryColor),
            ),
          ),
          child: child!,
        );
      },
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
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _primaryColor,
              onPrimary: Colors.white,
              onSurface: _textColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _timeController.text = picked.format(context);
      });
    }
  }


  void _showFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: BoxDecoration(
            color: _cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(
                    // ignore: deprecated_member_use
                    bottom: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Filtrer les trajets",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Date et heure",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  // ignore: deprecated_member_use
                                  color: _greyTextColor.withOpacity(0.3),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "Aujourd'hui",
                                style: GoogleFonts.poppins(),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  // ignore: deprecated_member_use
                                  color: _greyTextColor.withOpacity(0.3),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "Demain",
                                style: GoogleFonts.poppins(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () => _selectDate(context),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            // ignore: deprecated_member_use
                            color: _greyTextColor.withOpacity(0.3),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.calendar_today, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              "Choisir une date",
                              style: GoogleFonts.poppins(),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Heure de départ",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _selectTime(context),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  // ignore: deprecated_member_use
                                  color: _greyTextColor.withOpacity(0.3),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.access_time, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Heure spécifique",
                                    style: GoogleFonts.poppins(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  // ignore: deprecated_member_use
                                  color: _greyTextColor.withOpacity(0.3),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "Plage horaire",
                                style: GoogleFonts.poppins(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Nombre de places",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(4, (index) {
                          final seats = index + 1;
                          return ChoiceChip(
                            label: Text("$seats place${seats > 1 ? 's' : ''}"),
                            selected: seats == 2,
                            onSelected: (selected) {},
                            selectedColor: _primaryColor,
                            labelStyle: GoogleFonts.poppins(
                              color: seats == 2 ? Colors.white : _textColor,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Prix maximum",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Slider(
                        value: 20,
                        min: 5,
                        max: 50,
                        divisions: 9,
                        label: "20 TND",
                        onChanged: (value) {},
                        activeColor: _primaryColor,
                        // ignore: deprecated_member_use
                        inactiveColor: _primaryColor.withOpacity(0.2),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "5 TND",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: _greyTextColor,
                            ),
                          ),
                          Text(
                            "50 TND",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: _greyTextColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Options supplémentaires",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildFilterOption(
                        icon: Icons.ac_unit,
                        title: "Climatisation",
                        controller: _acController,
                      ),
                      _buildFilterOption(
                        icon: Icons.smoking_rooms,
                        title: "Fumeur accepté",
                        controller: _smokingController,
                      ),
                      _buildFilterOption(
                        icon: Icons.pets,
                        title: "Animaux acceptés",
                        controller: _animalsController,
                      ),
                      _buildFilterOption(
                        icon: Icons.work_outline,
                        title: "Coffre à bagages",
                        controller: _luggageController,
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(
                    // ignore: deprecated_member_use
                    top: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _acController.value = true;
                          _smokingController.value = false;
                          _animalsController.value = false;
                          _luggageController.value = true;
                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: BorderSide(color: _primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Réinitialiser",
                          style: GoogleFonts.poppins(
                            color: _primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Appliquer",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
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
    );
  }

  Widget _buildFilterOption({
    required IconData icon,
    required String title,
    required ValueNotifier<bool> controller,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: _greyTextColor),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: GoogleFonts.poppins())),
          AdvancedSwitch(
            controller: controller,
            activeColor: _primaryColor,
            // ignore: deprecated_member_use
            inactiveColor: _greyTextColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20),
            width: 42,
            height: 24,
          ),
        ],
      ),
    );
  }
}
