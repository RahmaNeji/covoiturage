import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();
  final TextEditingController _searchController = TextEditingController();

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF3A7DDB);
  static const _secondaryColor = Color(0xFF6C63FF);
  static const _backgroundColor = Color(0xFFF8F9FA);
  static const _cardColor = Colors.white;
  static const _textColor = Color(0xFF212529);
  static const _greyTextColor = Color(0xFF6C757D);
  static const _borderColor = Color(0xFFE9ECEF);
  static const _successColor = Color(0xFF28A745);
  static const _warningColor = Color(0xFFFFC107);
  static const _dangerColor = Color(0xFFDC3545);

  // Données simulées
  final List<Map<String, dynamic>> _featuredRides = [
    {
      'from': 'Tunis',
      'to': 'Sousse',
      'price': '15 TND',
      'time': '1h 30m',
      'seats': '3/4',
      'rating': '4.8',
      'isPopular': true,
      'departureTime': '15:30',
      'driver': {
        'name': 'Ahmed M.',
        'car': 'Toyota Corolla 2018',
        'rating': '4.9',
        'trips': '124',
      },
    },
    {
      'from': 'Tunis',
      'to': 'Hammamet',
      'price': '10 TND',
      'time': '45m',
      'seats': '2/4',
      'rating': '4.5',
      'isPopular': false,
      'departureTime': '09:00',
      'driver': {
        'name': 'Samia K.',
        'car': 'Renault Clio 2020',
        'rating': '4.7',
        'trips': '87',
      },
    },
    {
      'from': 'Tunis',
      'to': 'Bizerte',
      'price': '12 TND',
      'time': '1h',
      'seats': '1/4',
      'rating': '4.7',
      'isPopular': true,
      'departureTime': '18:00',
      'driver': {
        'name': 'Mohamed S.',
        'car': 'Peugeot 208',
        'rating': '4.8',
        'trips': '156',
      },
    },
  ];

  final List<Map<String, dynamic>> _nearbyDrivers = [
    {
      'name': 'Ahmed M.',
      'car': 'Toyota Corolla',
      'distance': '1.2 km',
      'rating': '4.9',
      'isOnline': true,
      'eta': '5 min',
    },
    {
      'name': 'Samia K.',
      'car': 'Renault Clio',
      'distance': '0.8 km',
      'rating': '4.7',
      'isOnline': true,
      'eta': '3 min',
    },
    {
      'name': 'Mohamed S.',
      'car': 'Peugeot 208',
      'distance': '2.1 km',
      'rating': '4.8',
      'isOnline': false,
      'eta': '8 min',
    },
  ];

  final List<Map<String, dynamic>> _rides = [
    {
      'from': 'Tunis',
      'to': 'Sousse',
      'date': 'Today, 15:30',
      'price': '15 TND',
      'status': 'Confirmed',
      'statusColor': _primaryColor,
      'driver': 'Ahmed M.',
      'car': 'Toyota Corolla',
      'passengers': ['Emma', 'Lucas', 'Sophia'],
    },
    {
      'from': 'Tunis',
      'to': 'Hammamet',
      'date': 'Tomorrow, 09:00',
      'price': '10 TND',
      'status': 'Pending',
      'statusColor': _warningColor,
      'driver': 'Samia K.',
      'car': 'Renault Clio',
      'passengers': ['Olivia', 'Noah'],
    },
    {
      'from': 'Tunis',
      'to': 'Bizerte',
      'date': 'Yesterday, 18:00',
      'price': '12 TND',
      'status': 'Completed',
      'statusColor': _successColor,
      'driver': 'Mohamed S.',
      'car': 'Peugeot 208',
      'passengers': ['Liam'],
    },
  ];

  final List<Map<String, dynamic>> _messages = [
    {
      'name': 'Ahmed M.',
      'message': 'I will be there in 5 minutes',
      'time': '10:30 AM',
      'unread': true,
      'isOnline': true,
      'avatar': 'A',
      'ride': 'Tunis to Sousse',
    },
    {
      'name': 'Samia K.',
      'message': 'Thanks for the ride!',
      'time': 'Yesterday',
      'unread': false,
      'isOnline': false,
      'avatar': 'S',
      'ride': 'Tunis to Hammamet',
    },
    {
      'name': 'Mohamed S.',
      'message': 'Where should we meet?',
      'time': '2 days ago',
      'unread': false,
      'isOnline': true,
      'avatar': 'M',
      'ride': 'Tunis to Bizerte',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar avec dégradé
            _buildModernAppBar(),
            // Contenu principal
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                children: [
                  _buildHomeTab(),
                  _buildRidesTab(),
                  _buildMessagesTab(),
                  _buildProfileTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      // Navigation flottante
      bottomNavigationBar: _buildFloatingNavBar(),
    );
  }

  // Construction de l'AppBar moderne avec dégradé
  Widget _buildModernAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_primaryColor, _secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Logo avec couleur blanche
              SvgPicture.asset(
                'assets/logo_covoitX.svg',
                height: 30,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Location',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  Text(
                    'Tunis, Tunisia',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Icône de notification avec badge
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_none, 
                        size: 28, color: Colors.white),
                    onPressed: () {
                      _showNotificationPanel();
                    },
                  ),
                  Positioned(
                    right: 12,
                    top: 12,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Barre de recherche
          _buildSearchField(),
        ],
      ),
    );
  }

  // Barre de recherche avec filtres
  Widget _buildSearchField() {
    return GestureDetector(
      onTap: () {
        _showSearchModal(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: _greyTextColor),
            const SizedBox(width: 8),
            Text(
              'Where do you want to go?',
              style: GoogleFonts.poppins(
                color: _greyTextColor,
                fontSize: 14,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.tune, color: _primaryColor),
              onPressed: () {
                _showFilterModal(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Onglet Accueil
  Widget _buildHomeTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 16),
          // Actions rapides
          _buildQuickActions(),
          const SizedBox(height: 24),
          // Trajets en vedette
          _buildFeaturedRides(),
          const SizedBox(height: 16),
          // Conducteurs à proximité
          _buildNearbyDrivers(),
          const SizedBox(height: 16),
          // Promotions spéciales
          _buildPromotions(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // Actions rapides (Conduire, Passager, Planifier, Favoris)
  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildActionButton(
            icon: MdiIcons.carOutline,
            label: 'Drive',
            color: _primaryColor,
            onTap: () {
              _showCreateRideModal(context);
            },
          ),
          _buildActionButton(
            icon: MdiIcons.carMultiple,
            label: 'Ride',
            color: _secondaryColor,
            onTap: () {
              _showFindRideModal(context);
            },
          ),
          _buildActionButton(
            icon: Icons.schedule,
            label: 'Schedule',
            color: Colors.orange,
            onTap: () {
              _showScheduleModal(context);
            },
          ),
          _buildActionButton(
            icon: Icons.star_outline,
            label: 'Favorites',
            color: Colors.purple,
            onTap: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
        ],
      ),
    );
  }

  // Bouton d'action
  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 28, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Trajets en vedette
  Widget _buildFeaturedRides() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Featured Rides',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: _textColor,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/all-rides');
                },
                child: Text(
                  'See all',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: _primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _featuredRides.length,
              itemBuilder: (context, index) {
                final ride = _featuredRides[index];
                return Padding(
                  padding: EdgeInsets.only(right: index == _featuredRides.length - 1 ? 0 : 12),
                  child: _buildFeaturedRideCard(
                    from: ride['from'],
                    to: ride['to'],
                    price: ride['price'],
                    time: ride['time'],
                    seats: ride['seats'],
                    rating: ride['rating'],
                    isPopular: ride['isPopular'],
                    departureTime: ride['departureTime'],
                    driver: ride['driver'],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Carte de trajet en vedette
  Widget _buildFeaturedRideCard({
    required String from,
    required String to,
    required String price,
    required String time,
    required String seats,
    required String rating,
    required bool isPopular,
    required String departureTime,
    required Map<String, dynamic> driver,
  }) {
    return GestureDetector(
      onTap: () {
        _showRideDetailsModal(context, {
          'from': from,
          'to': to,
          'price': price,
          'time': time,
          'seats': seats,
          'rating': rating,
          'departureTime': departureTime,
          'driver': driver,
        });
      },
      child: Container(
        width: 240,
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info trajet
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          from,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 3),
                    child: Container(
                      width: 2,
                      height: 12,
                      color: _greyTextColor.withOpacity(0.3),
                      margin: const EdgeInsets.symmetric(vertical: 2),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          to,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Détails du trajet
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildRideDetail(Icons.access_time, time),
                      _buildRideDetail(Icons.people_outline, seats),
                      _buildRideDetail(Icons.star_rate, rating),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Conducteur
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _primaryColor.withOpacity(0.1),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          driver['name'].substring(0, 1),
                          style: GoogleFonts.poppins(
                            color: _primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            driver['name'],
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            driver['car'],
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: _greyTextColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Prix et bouton de réservation
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        price,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: _primaryColor,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [_primaryColor, _secondaryColor],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Book Now',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isPopular)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        'Popular',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Détail du trajet (icône + texte)
  Widget _buildRideDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: _greyTextColor),
        const SizedBox(width: 4),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: _greyTextColor,
          ),
        ),
      ],
    );
  }

  // Conducteurs à proximité
  Widget _buildNearbyDrivers() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nearby Drivers',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: _textColor,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/all-drivers');
                },
                child: Text(
                  'See all',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: _primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _nearbyDrivers.length,
              itemBuilder: (context, index) {
                final driver = _nearbyDrivers[index];
                return Padding(
                  padding: EdgeInsets.only(right: index == _nearbyDrivers.length - 1 ? 0 : 12),
                  child: _buildDriverCard(
                    name: driver['name'],
                    car: driver['car'],
                    distance: driver['distance'],
                    rating: driver['rating'],
                    isOnline: driver['isOnline'],
                    eta: driver['eta'],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Carte de conducteur
  Widget _buildDriverCard({
    required String name,
    required String car,
    required String distance,
    required String rating,
    required bool isOnline,
    required String eta,
  }) {
    return GestureDetector(
      onTap: () {
        _showDriverProfileModal(context, {
          'name': name,
          'car': car,
          'distance': distance,
          'rating': rating,
          'isOnline': isOnline,
          'eta': eta,
        });
      },
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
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
                Stack(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _primaryColor.withOpacity(0.1),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        name.substring(0, 1),
                        style: GoogleFonts.poppins(
                          color: _primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (isOnline)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      car,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDriverInfo(Icons.location_on, distance),
                _buildDriverInfo(Icons.star, rating),
                _buildDriverInfo(Icons.timer, eta),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Info conducteur (icône + texte)
  Widget _buildDriverInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: _greyTextColor),
        const SizedBox(width: 2),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: _greyTextColor,
          ),
        ),
      ],
    );
  }

  // Promotions spéciales
  Widget _buildPromotions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Special Promotions',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_secondaryColor, _primaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'LIMITED OFFER',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '20% OFF your first 5 rides',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Use code: COVOITX20 at checkout',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    onPressed: () {
                      // Action pour utiliser le code promo
                    },
                    child: Text(
                      'Use Now',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _primaryColor,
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
  }

  // Onglet Trajets
  Widget _buildRidesTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 16),
          // Filtres
          _buildFilterChips(),
          const SizedBox(height: 16),
          // Liste des trajets
          _buildRidesList(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // Chips de filtrage
  Widget _buildFilterChips() {
    final List<String> filters = ['Upcoming', 'Completed', 'Cancelled', 'All'];
    
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: filters.map((filter) {
          final isSelected = filter == 'Upcoming';
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(
                filter,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: isSelected ? Colors.white : _greyTextColor,
                ),
              ),
              selected: isSelected,
              onSelected: (bool selected) {
                // Action de filtrage
              },
              backgroundColor: Colors.white,
              selectedColor: _primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected ? _primaryColor : _borderColor,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // Liste des trajets
  Widget _buildRidesList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _rides.length,
      itemBuilder: (context, index) {
        final ride = _rides[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildRideListItem(
            from: ride['from'],
            to: ride['to'],
            date: ride['date'],
            price: ride['price'],
            status: ride['status'],
            statusColor: ride['statusColor'],
            driver: ride['driver'],
            car: ride['car'],
            passengers: ride['passengers'],
          ),
        );
      },
    );
  }

  // Élément de liste de trajet
  Widget _buildRideListItem({
    required String from,
    required String to,
    required String date,
    required String price,
    required String status,
    required Color statusColor,
    required String driver,
    required String car,
    required List<String> passengers,
  }) {
    return GestureDetector(
      onTap: () {
        _showRideDetailsModal(context, {
          'from': from,
          'to': to,
          'date': date,
          'price': price,
          'status': status,
          'statusColor': statusColor,
          'driver': driver,
          'car': car,
          'passengers': passengers,
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  from,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 3),
              child: Container(
                width: 2,
                height: 12,
                color: _greyTextColor.withOpacity(0.3),
                margin: const EdgeInsets.symmetric(vertical: 2),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  to,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _primaryColor.withOpacity(0.1),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    driver.substring(0, 1),
                    style: GoogleFonts.poppins(
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      driver,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      car,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: _greyTextColor,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _primaryColor,
                      ),
                    ),
                    Text(
                      date,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: _greyTextColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (passengers.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Passengers:',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: passengers.map((passenger) {
                  return Chip(
                    label: Text(
                      passenger,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                      ),
                    ),
                    backgroundColor: _backgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: _borderColor,
                        width: 1,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Onglet Messages
  Widget _buildMessagesTab() {
    return Column(
      children: [
        const SizedBox(height: 16),
        // Barre de recherche de messages
        _buildMessageSearchBar(),
        const SizedBox(height: 16),
        // Liste des messages
        Expanded(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final message = _messages[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildMessageItem(
                  name: message['name'],
                  message: message['message'],
                  time: message['time'],
                  unread: message['unread'],
                  isOnline: message['isOnline'],
                  avatar: message['avatar'],
                  ride: message['ride'],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Barre de recherche de messages
  Widget _buildMessageSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: _greyTextColor),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search messages...',
                  hintStyle: GoogleFonts.poppins(
                    color: _greyTextColor,
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Élément de message
  Widget _buildMessageItem({
    required String name,
    required String message,
    required String time,
    required bool unread,
    required bool isOnline,
    required String avatar,
    required String ride,
  }) {
    return GestureDetector(
      onTap: () {
        _showChatScreen(context, {
          'name': name,
          'avatar': avatar,
          'ride': ride,
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _primaryColor.withOpacity(0.1),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    avatar,
                    style: GoogleFonts.poppins(
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ),
                if (isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: unread ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        time,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: _greyTextColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ride,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: _greyTextColor,
                      fontWeight: unread ? FontWeight.w500 : FontWeight.w400,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (unread)
              Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.only(left: 8),
                decoration: const BoxDecoration(
                  color: _primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Onglet Profil
  Widget _buildProfileTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 24),
          // En-tête du profil
          _buildProfileHeader(),
          const SizedBox(height: 24),
          // Options du profil
          _buildProfileOptions(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // En-tête du profil
  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [_primaryColor, _secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),
            GestureDetector(
              onTap: () {
                _showEditProfileModal(context);
              },
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _primaryColor,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.edit,
                  size: 18,
                  color: _primaryColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'John Doe',
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'john.doe@example.com',
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: _greyTextColor,
          ),
        ),
        const SizedBox(height: 16),
        // Statistiques
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: _cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildProfileStat('4.9', 'Rating'),
              _buildProfileStat('42', 'Trips'),
              _buildProfileStat('2', 'Vehicles'),
            ],
          ),
        ),
      ],
    );
  }

  // Statistique du profil
  Widget _buildProfileStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: _primaryColor,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: _greyTextColor,
          ),
        ),
      ],
    );
  }

  // Options du profil
  Widget _buildProfileOptions() {
    final List<Map<String, dynamic>> options = [
      {'icon': Icons.person_outline, 'title': 'Edit Profile'},
      {'icon': Icons.payment, 'title': 'Payment Methods'},
      {'icon': Icons.history, 'title': 'Ride History'},
      {'icon': Icons.star_outline, 'title': 'Favorites'},
      {'icon': Icons.notifications_none, 'title': 'Notifications'},
      {'icon': Icons.help_outline, 'title': 'Help & Support'},
      {'icon': Icons.settings, 'title': 'Settings'},
      {'icon': Icons.logout, 'title': 'Logout', 'isLogout': true},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: options.map((option) {
          final isLogout = option['isLogout'] ?? false;
          return Column(
            children: [
              _buildProfileOption(
                icon: option['icon'],
                title: option['title'],
                isLogout: isLogout,
                onTap: () {
                  if (option['title'] == 'Logout') {
                    _showLogoutConfirmation(context);
                  } else {
                    // Naviguer vers la page correspondante
                  }
                },
              ),
              if (option != options.last)
                const Divider(height: 1, indent: 16, endIndent: 16),
            ],
          );
        }).toList(),
      ),
    );
  }

  // Option du profil
  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    bool isLogout = false,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isLogout
              ? Colors.red.withOpacity(0.1)
              : _primaryColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isLogout ? Colors.red : _primaryColor,
        ),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          color: isLogout ? Colors.red : _textColor,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: isLogout ? Colors.red : _greyTextColor,
      ),
      onTap: onTap,
    );
  }

  // Barre de navigation flottante
  Widget _buildFloatingNavBar() {
    final List<Map<String, dynamic>> navItems = [
      {
        'icon': Icons.home,
        'outlined': Icons.home_outlined,
        'label': 'Home',
      },
      {
        'icon': Icons.directions_car,
        'outlined': Icons.directions_car_outlined,
        'label': 'Rides',
      },
      {
        'icon': Icons.message,
        'outlined': Icons.message_outlined,
        'label': 'Messages',
      },
      {
        'icon': Icons.person,
        'outlined': Icons.person_outlined,
        'label': 'Profile',
      },
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
            _pageController.jumpToPage(index);
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: _cardColor,
          selectedItemColor: _primaryColor,
          unselectedItemColor: _greyTextColor,
          selectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
          unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
          items: navItems.map((item) {
            final isSelected = _currentIndex == navItems.indexOf(item);
            return BottomNavigationBarItem(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? _primaryColor.withOpacity(0.1)
                      : Colors.transparent,
                ),
                child: Icon(
                  isSelected ? item['icon'] : item['outlined'],
                  size: 24,
                ),
              ),
              label: item['label'],
            );
          }).toList(),
        ),
      ),
    );
  }

  // Fonctions pour les modales et écrans supplémentaires

  void _showSearchModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _greyTextColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Where do you want to go?',
                  hintStyle: GoogleFonts.poppins(),
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: _backgroundColor,
                ),
                style: GoogleFonts.poppins(),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    _buildRecentSearchItem('Tunis to Sousse'),
                    _buildRecentSearchItem('Tunis to Hammamet'),
                    _buildRecentSearchItem('Tunis to Bizerte'),
                    _buildRecentSearchItem('Tunis to Djerba'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRecentSearchItem(String searchText) {
    return ListTile(
      leading: const Icon(Icons.history, color: _greyTextColor),
      title: Text(searchText, style: GoogleFonts.poppins()),
      trailing: IconButton(
        icon: const Icon(Icons.arrow_outward, size: 18),
        onPressed: () {},
      ),
    );
  }

  void _showFilterModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _greyTextColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                'Filter Rides',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildFilterOption('Departure Time', Icons.access_time),
              _buildFilterOption('Price Range', Icons.attach_money),
              _buildFilterOption('Vehicle Type', Icons.directions_car),
              _buildFilterOption('Rating', Icons.star),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Apply Filters',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterOption(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: _greyTextColor),
          const SizedBox(width: 12),
          Text(
            title,
            style: GoogleFonts.poppins(),
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: _greyTextColor),
        ],
      ),
    );
  }

  void _showCreateRideModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _greyTextColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                'Create a Ride',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              _buildFormField('From', Icons.location_on),
              const SizedBox(height: 16),
              _buildFormField('To', Icons.location_on),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildFormField('Date', Icons.calendar_today),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildFormField('Time', Icons.access_time),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildFormField('Price per seat', Icons.attach_money),
              const SizedBox(height: 16),
              _buildFormField('Available seats', Icons.people),
              const SizedBox(height: 16),
              _buildFormField('Vehicle', Icons.directions_car),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _showRideCreatedSuccess(context);
                  },
                  child: Text(
                    'Publish Ride',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFormField(String label, IconData icon) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(),
        prefixIcon: Icon(icon, color: _greyTextColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _borderColor),
        ),
      ),
    );
  }

  void _showRideCreatedSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _successColor.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 40,
                  color: _successColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Ride Created!',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your ride has been successfully published and is now visible to other users.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'OK',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showFindRideModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _greyTextColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                'Find a Ride',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              _buildFormField('From', Icons.location_on),
              const SizedBox(height: 16),
              _buildFormField('To', Icons.location_on),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildFormField('Date', Icons.calendar_today),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildFormField('Passengers', Icons.people),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      _currentIndex = 0; // Rediriger vers l'onglet Accueil
                      _pageController.jumpToPage(0);
                    });
                  },
                  child: Text(
                    'Search Rides',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showScheduleModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _greyTextColor.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Text(
                'Schedule a Ride',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              _buildScheduleOption('One-time ride', Icons.calendar_today),
              _buildScheduleOption('Daily commute', Icons.repeat),
              _buildScheduleOption('Weekly commute', Icons.date_range),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildScheduleOption(String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: _primaryColor),
      title: Text(title, style: GoogleFonts.poppins()),
      trailing: const Icon(Icons.chevron_right, color: _greyTextColor),
      onTap: () {
        Navigator.pop(context);
        _showCreateRideModal(context);
      },
    );
  }

  void _showRideDetailsModal(BuildContext context, Map<String, dynamic> ride) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: _greyTextColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  'Ride Details',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                _buildRideDetailSection(
                  'Route',
                  [
                    _buildRouteDetail('From', ride['from'], Icons.location_on, _primaryColor),
                    const SizedBox(height: 8),
                    _buildRouteDetail('To', ride['to'], Icons.location_on, Colors.red),
                  ],
                ),
                const SizedBox(height: 24),
                _buildRideDetailSection(
                  'Departure',
                  [
                    _buildRouteDetail('Date', ride['date'], Icons.calendar_today, _greyTextColor),
                    const SizedBox(height: 8),
                    _buildRouteDetail('Time', ride['departureTime'], Icons.access_time, _greyTextColor),
                  ],
                ),
                const SizedBox(height: 24),
                _buildRideDetailSection(
                  'Details',
                  [
                    _buildRouteDetail('Price', ride['price'], Icons.attach_money, _primaryColor),
                    const SizedBox(height: 8),
                    _buildRouteDetail('Duration', ride['time'], Icons.timer, _greyTextColor),
                    const SizedBox(height: 8),
                    _buildRouteDetail('Available seats', ride['seats'], Icons.people, _greyTextColor),
                  ],
                ),
                const SizedBox(height: 24),
                _buildRideDetailSection(
                  'Driver',
                  [
                    _buildDriverInfoCard(ride['driver']),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      _showBookingConfirmation(context, ride);
                    },
                    child: Text(
                      'Book Now',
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
        );
      },
    );
  }

  Widget _buildRideDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildRouteDetail(String label, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: _greyTextColor,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDriverInfoCard(Map<String, dynamic> driver) {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _primaryColor.withOpacity(0.1),
          ),
          alignment: Alignment.center,
          child: Text(
            driver['name'].substring(0, 1),
            style: GoogleFonts.poppins(
              color: _primaryColor,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                driver['name'],
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                driver['car'],
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: _greyTextColor,
                ),
              ),
            ],
          ),
        ),
        Column(
          children: [
            Row(
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  driver['rating'],
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Text(
              '${driver['trips']} trips',
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: _greyTextColor,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showBookingConfirmation(BuildContext context, Map<String, dynamic> ride) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _primaryColor.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.check_circle_outline,
                  size: 40,
                  color: _primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Confirm Booking',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${ride['from']} to ${ride['to']}',
                style: GoogleFonts.poppins(
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${ride['date']} at ${ride['departureTime']}',
                style: GoogleFonts.poppins(
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Price:',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    ride['price'],
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: _primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: _borderColor),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        _showBookingSuccess(context, ride);
                      },
                      child: Text(
                        'Confirm',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showBookingSuccess(BuildContext context, Map<String, dynamic> ride) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _successColor.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 40,
                  color: _successColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Booking Confirmed!',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your ride from ${ride['from']} to ${ride['to']} has been successfully booked.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showChatScreen(context, {
                    'name': ride['driver']['name'],
                    'avatar': ride['driver']['name'].substring(0, 1),
                    'ride': '${ride['from']} to ${ride['to']}',
                  });
                },
                child: Text(
                  'Message Driver',
                  style: GoogleFonts.poppins(
                    color: _primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'OK',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDriverProfileModal(BuildContext context, Map<String, dynamic> driver) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: _greyTextColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _primaryColor.withOpacity(0.1),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    driver['name'].substring(0, 1),
                    style: GoogleFonts.poppins(
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 36,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  driver['name'],
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  driver['car'],
                  style: GoogleFonts.poppins(
                    color: _greyTextColor,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDriverStat('Rating', driver['rating'], Icons.star, Colors.amber),
                    const SizedBox(width: 24),
                    _buildDriverStat('Distance', driver['distance'], Icons.location_on, _primaryColor),
                    const SizedBox(width: 24),
                    _buildDriverStat('ETA', driver['eta'], Icons.timer, _secondaryColor),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _backgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildDriverDetail('Phone', '+216 12 345 678', Icons.phone),
                      const SizedBox(height: 12),
                      _buildDriverDetail('Email', '${driver['name'].split(' ')[0].toLowerCase()}@example.com', Icons.email),
                      const SizedBox(height: 12),
                      _buildDriverDetail('Member since', 'Jan 2022', Icons.calendar_today),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      _showChatScreen(context, {
                        'name': driver['name'],
                        'avatar': driver['name'].substring(0, 1),
                        'ride': 'Current location to destination',
                      });
                    },
                    child: Text(
                      'Message Driver',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Close',
                    style: GoogleFonts.poppins(
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDriverStat(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.1),
          ),
          child: Icon(icon, size: 24, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: _greyTextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildDriverDetail(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: _greyTextColor),
        const SizedBox(width: 12),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: _greyTextColor,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  void _showChatScreen(BuildContext context, Map<String, dynamic> chat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chat['name'],
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  chat['ride'],
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {},
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _buildChatBubble(
                      isMe: false,
                      message: 'Hi there! I\'m on my way.',
                      time: '10:30 AM',
                    ),
                    _buildChatBubble(
                      isMe: true,
                      message: 'Great! I\'ll be waiting at the pickup point.',
                      time: '10:32 AM',
                    ),
                    _buildChatBubble(
                      isMe: false,
                      message: 'ETA is about 5 minutes.',
                      time: '10:33 AM',
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(
                      color: _borderColor,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () {},
                    ),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: GoogleFonts.poppins(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: _backgroundColor,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatBubble({required bool isMe, required String message, required String time}) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: isMe ? _primaryColor : _backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: isMe ? const Radius.circular(16) : Radius.zero,
            bottomRight: isMe ? Radius.zero : const Radius.circular(16),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: GoogleFonts.poppins(
                color: isMe ? Colors.white : _textColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              time,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: isMe ? Colors.white.withOpacity(0.7) : _greyTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProfileModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: _greyTextColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  'Edit Profile',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [_primaryColor, _secondaryColor],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _primaryColor,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: _primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildProfileFormField('Full Name', 'John Doe'),
                const SizedBox(height: 16),
                _buildProfileFormField('Email', 'john.doe@example.com'),
                const SizedBox(height: 16),
                _buildProfileFormField('Phone', '+216 12 345 678'),
                const SizedBox(height: 16),
                _buildProfileFormField('Address', '123 Main St, Tunis'),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      _showProfileUpdatedSuccess(context);
                    },
                    child: Text(
                      'Save Changes',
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
        );
      },
    );
  }

  Widget _buildProfileFormField(String label, String initialValue) {
    return TextFormField(
      initialValue: initialValue,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: _borderColor),
        ),
      ),
    );
  }

  void _showProfileUpdatedSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _successColor.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 40,
                  color: _successColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Profile Updated!',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your profile has been successfully updated.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'OK',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _dangerColor.withOpacity(0.1),
                ),
                child: Icon(
                  Icons.logout,
                  size: 40,
                  color: _dangerColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Logout?',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to logout from your account?',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: _greyTextColor,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: _borderColor),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _dangerColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        // Logique de déconnexion
                      },
                      child: Text(
                        'Logout',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showNotificationPanel() {
    // Implémentation du panneau de notifications
  }
}