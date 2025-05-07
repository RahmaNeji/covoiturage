import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late TabController _tabController;
  final _searchController = TextEditingController();
  final _departureController = TextEditingController();
  final _destinationController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _carModelController = TextEditingController();
  final _seatsController = TextEditingController();
  final _priceController = TextEditingController();
  final _acController = ValueNotifier<bool>(true);
  final _smokingController = ValueNotifier<bool>(false);
  final _animalsController = ValueNotifier<bool>(false);
  final _luggageController = ValueNotifier<bool>(true);

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _primaryLightColor = Color(0xFF1ADE31);
  static const _secondaryColor = Color(0xFFFFA726);
  static const _textColor = Color(0xFF2E3E5C);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _backgroundColor = Color(0xFFF5F5F5);
  static const _cardColor = Colors.white;
  static const _errorColor = Color(0xFFFF5842);
  static const _successColor = Color(0xFF4CAF50);

  // Liste des écrans
  late final List<Widget> _screens = [
    _buildHomeScreen(), // Nouvel écran Home
    _buildSearchRideScreen(),
    _buildMyRidesScreen(),
    _buildMessagesScreen(),
    _buildProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _timeController.text = DateFormat('HH:mm').format(DateTime.now());
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _departureController.dispose();
    _destinationController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _carModelController.dispose();
    _seatsController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: _backgroundColor,
      appBar: _currentIndex != 3 ? _buildAppBar() : null,
      drawer: _buildDrawer(),
      body: _screens[_currentIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton:
          _currentIndex == 1 ||
                  _currentIndex ==
                      2 // Modifié pour correspondre aux nouveaux index
              ? _buildFloatingActionButton()
              : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  PreferredSizeWidget _buildAppBar() {
    List<String> titles = [
      "Accueil", // Nouveau titre
      "Rechercher un trajet",
      "Mes réservations",
      "Messages",
      "Mon profil",
    ];

    return AppBar(
      title: Text(
        titles[_currentIndex],
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: _textColor,
        ),
      ),
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.menu, color: _primaryColor),
        ),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      actions: [
        if (_currentIndex == 0 || _currentIndex == 2)
          IconButton(
            icon: badges.Badge(
              badgeStyle: const badges.BadgeStyle(
                badgeColor: _errorColor,
                padding: EdgeInsets.all(5),
              ),
              badgeContent: const Text(
                '3',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
              position: badges.BadgePosition.topEnd(top: -5, end: -5),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: _primaryColor,
                ),
              ),
            ),
            onPressed: () => _showNotifications(),
          ),
        const SizedBox(width: 10),
      ],
      elevation: 0,
      backgroundColor: _cardColor,
      bottom: _currentIndex == 1 ? _buildTabBar() : null,
    );
  }

  PreferredSizeWidget _buildTabBar() {
    return TabBar(
      controller: _tabController,
      labelColor: _primaryColor,
      unselectedLabelColor: _greyTextColor,
      indicatorColor: _primaryColor,
      indicatorWeight: 3,
      labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
      tabs: const [
        Tab(text: "À venir"),
        Tab(text: "Passés"),
        Tab(text: "Annulés"),
      ],
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.8,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildDrawerHeader(),
          _buildDrawerItem(
            icon: Icons.person_outline,
            title: "Mon profil",
            onTap: () {
              Navigator.pop(context);
              setState(() => _currentIndex = 3);
            },
          ),
          _buildDrawerItem(
            icon: Icons.history,
            title: "Historique",
            onTap: () {
              Navigator.pop(context);
              setState(() => _currentIndex = 1);
              _tabController.animateTo(1);
            },
          ),
          _buildDrawerItem(
            icon: Icons.credit_card,
            title: "Moyens de paiement",
            onTap: () => _navigateToPayments(),
          ),
          _buildDrawerItem(
            icon: Icons.star_outline,
            title: "Évaluations",
            badge: "4.8",
            onTap: () => _navigateToRatings(),
          ),
          _buildDrawerItem(
            icon: Icons.local_offer_outlined,
            title: "Promotions",
            onTap: () => _navigateToPromotions(),
          ),
          _buildDrawerItem(
            icon: Icons.help_outline,
            title: "Aide & FAQ",
            onTap: () => _navigateToHelp(),
          ),
          _buildDrawerItem(
            icon: Icons.settings_outlined,
            title: "Paramètres",
            onTap: () => _navigateToSettings(),
          ),
          const Divider(indent: 20, endIndent: 20),
          _buildDrawerItem(
            icon: Icons.logout,
            title: "Déconnexion",
            onTap: () => _logout(),
            color: _errorColor,
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Version 1.0.0",
              style: GoogleFonts.poppins(fontSize: 12, color: _greyTextColor),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return DrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_primaryColor, _primaryLightColor],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://randomuser.me/api/portraits/men/32.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Mohamed Ali",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Vérifié ✓",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 5),
                Text(
                  "4.8 (56 avis)",
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    String? badge,
    Color? color,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: (color ?? _primaryColor).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color ?? _primaryColor, size: 22),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: color ?? _textColor,
        ),
      ),
      trailing:
          badge != null
              ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badge,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: _primaryColor,
                  ),
                ),
              )
              : null,
      onTap: onTap,
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomNavItem(icon: Icons.home, label: "Accueil", index: 0),
            _buildBottomNavItem(
              icon: Icons.search,
              label: "Recherche",
              index: 1,
            ),
            const SizedBox(width: 40), // Espace pour le FAB
            _buildBottomNavItem(
              icon: Icons.message_outlined,
              label: "Messages",
              index:
                  3, // Index changé à 3 car nous avons ajouté un nouvel écran
              badge: true,
            ),
            _buildBottomNavItem(
              icon: Icons.person_outline,
              label: "Profil",
              index: 4, // Index changé à 4
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required int index,
    bool badge = false,
  }) {
    return IconButton(
      icon: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          badge
              ? badges.Badge(
                badgeStyle: const badges.BadgeStyle(
                  badgeColor: _errorColor,
                  padding: EdgeInsets.all(5),
                ),
                badgeContent: const Text(
                  '3',
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
                position: badges.BadgePosition.topEnd(top: -5, end: -12),
                child: Icon(
                  icon,
                  color:
                      _currentIndex == index ? _primaryColor : _greyTextColor,
                ),
              )
              : Icon(
                icon,
                color: _currentIndex == index ? _primaryColor : _greyTextColor,
              ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: _currentIndex == index ? _primaryColor : _greyTextColor,
            ),
          ),
        ],
      ),
      onPressed: () => setState(() => _currentIndex = index),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      backgroundColor: _primaryColor,
      onPressed: () => _offerRide(),
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }

  // Écrans de l'application
  // Écrans de l'application
  Widget _buildHomeScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(),
          const SizedBox(height: 24),
          _buildStatisticsSection(),
          const SizedBox(height: 24),
          _buildUpcomingRidesSection(),
          const SizedBox(height: 24),
          _buildPopularDriversSection(),
          const SizedBox(height: 24),
          _buildPromotionsSection(),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_primaryColor, _primaryLightColor],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Bonjour, Mohamed",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://randomuser.me/api/portraits/men/32.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            "Où souhaitez-vous aller aujourd'hui ?",
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _currentIndex = 1),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.search, color: _primaryColor),
                        const SizedBox(width: 8),
                        Text(
                          "Rechercher",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: _primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: () => _offerRide(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add_circle_outline,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Proposer",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Votre activité",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.directions_car,
                title: "12",
                subtitle: "Trajets",
                color: _primaryColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                icon: Icons.account_balance_wallet,
                title: "145€",
                subtitle: "Économisés",
                color: _secondaryColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                icon: Icons.co2,
                title: "45kg",
                subtitle: "CO₂ évité",
                color: _successColor,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.poppins(fontSize: 12, color: _greyTextColor),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingRidesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Vos trajets à venir",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: _textColor,
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _currentIndex = 2),
              child: Text(
                "Voir tous",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _primaryColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _buildUpcomingRideCard(
          date: "Aujourd'hui",
          time: "14:30",
          departure: "Casablanca",
          destination: "Rabat",
          driver: "Ahmed Hassan",
          price: "70 DH",
          status: "Confirmé",
          isDriver: false,
        ),
        const SizedBox(height: 12),
        _buildUpcomingRideCard(
          date: "Demain",
          time: "09:15",
          departure: "Rabat",
          destination: "Casablanca",
          driver: "Vous",
          price: "75 DH",
          status: "3 passagers",
          isDriver: true,
        ),
      ],
    );
  }

  Widget _buildUpcomingRideCard({
    required String date,
    required String time,
    required String departure,
    required String destination,
    required String driver,
    required String price,
    required String status,
    required bool isDriver,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$date · $time",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: _primaryColor,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color:
                      isDriver
                          ? _secondaryColor.withOpacity(0.1)
                          : _primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isDriver ? "Conducteur" : "Passager",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDriver ? _secondaryColor : _primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Column(
                children: [
                  const Icon(Icons.circle, color: _primaryColor, size: 12),
                  Container(
                    width: 1,
                    height: 30,
                    color: _greyTextColor.withOpacity(0.5),
                  ),
                  const Icon(Icons.location_on, color: _errorColor, size: 14),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      departure,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: _textColor,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      destination,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: _textColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: NetworkImage(
                          isDriver
                              ? 'https://randomuser.me/api/portraits/men/32.jpg'
                              : 'https://randomuser.me/api/portraits/men/41.jpg',
                        ),
                        fit: BoxFit.cover,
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
                          fontWeight: FontWeight.w500,
                          color: _textColor,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          Text(
                            " 4.8",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: _greyTextColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    price,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _primaryColor,
                    ),
                  ),
                  Text(
                    status,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _greyTextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPopularDriversSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Conducteurs populaires",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildDriverCard(
                name: "Sara Alami",
                rating: "4.9",
                image: "https://randomuser.me/api/portraits/women/33.jpg",
                rides: "128",
              ),
              _buildDriverCard(
                name: "Karim Mansouri",
                rating: "4.8",
                image: "https://randomuser.me/api/portraits/men/41.jpg",
                rides: "95",
              ),
              _buildDriverCard(
                name: "Leila Bennani",
                rating: "4.7",
                image: "https://randomuser.me/api/portraits/women/67.jpg",
                rides: "87",
              ),
              _buildDriverCard(
                name: "Omar Tazi",
                rating: "4.9",
                image: "https://randomuser.me/api/portraits/men/29.jpg",
                rides: "112",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDriverCard({
    required String name,
    required String rating,
    required String image,
    required String rides,
  }) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              color: _textColor,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 14),
              Text(
                " $rating",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _textColor,
                ),
              ),
            ],
          ),
          Text(
            "$rides trajets",
            style: GoogleFonts.poppins(fontSize: 11, color: _greyTextColor),
          ),
        ],
      ),
    );
  }

  Widget _buildPromotionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Promotions",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_secondaryColor, _secondaryColor.withRed(220)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.discount, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "PROMO50",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                "50% de réduction sur votre prochain trajet !",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Valable jusqu'au 30 mai 2025",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _secondaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "Appliquer",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchRideScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(),
          const SizedBox(height: 20),
          _buildQuickAccessButtons(),
          const SizedBox(height: 20),
          _buildPopularDestinations(),
          const SizedBox(height: 20),
          _buildRecentRides(),
        ],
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
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.my_location,
                    color: _primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _departureController,
                    decoration: InputDecoration(
                      hintText: "Départ",
                      hintStyle: GoogleFonts.poppins(color: _greyTextColor),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                ),
                if (_departureController.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(
                      Icons.close,
                      size: 18,
                      color: _greyTextColor,
                    ),
                    onPressed: () => _departureController.clear(),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: Colors.red,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _destinationController,
                    decoration: InputDecoration(
                      hintText: "Destination",
                      hintStyle: GoogleFonts.poppins(color: _greyTextColor),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                ),
                if (_destinationController.text.isNotEmpty)
                  IconButton(
                    icon: const Icon(
                      Icons.close,
                      size: 18,
                      color: _greyTextColor,
                    ),
                    onPressed: () => _destinationController.clear(),
                  ),
              ],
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
                "Rechercher des trajets",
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
                  color: _secondaryColor,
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

  Widget _buildMyRidesScreen() {
    return TabBarView(
      controller: _tabController,
      children: [
        _buildUpcomingRides(),
        _buildPastRides(),
        _buildCancelledRides(),
      ],
    );
  }

  Widget _buildUpcomingRides() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildRideItem(
          status: "Confirmé",
          statusColor: _primaryColor,
          from: "Tunis",
          to: "Sousse",
          date: "15 juin 2023",
          time: "08:30",
          price: "12 TND",
          seats: "2/4 places",
          driver: "Ahmed",
          rating: "4.8",
          car: "Peugeot 208",
          showActions: true,
        ),
        const SizedBox(height: 16),
        _buildRideItem(
          status: "En attente",
          statusColor: Colors.orange,
          from: "Sfax",
          to: "Tunis",
          date: "18 juin 2023",
          time: "16:00",
          price: "18 TND",
          seats: "1/3 places",
          driver: "Mohamed",
          rating: "4.5",
          car: "Renault Clio",
          showActions: true,
        ),
      ],
    );
  }

  Widget _buildPastRides() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildRideItem(
          status: "Terminé",
          statusColor: Colors.green,
          from: "Nabeul",
          to: "Hammamet",
          date: "10 juin 2023",
          time: "10:15",
          price: "8 TND",
          seats: "4/4 places",
          driver: "Ali",
          rating: "4.9",
          car: "Hyundai i20",
          showRating: true,
        ),
        const SizedBox(height: 16),
        _buildRideItem(
          status: "Terminé",
          statusColor: Colors.green,
          from: "Tunis",
          to: "Bizerte",
          date: "5 juin 2023",
          time: "14:30",
          price: "10 TND",
          seats: "3/4 places",
          driver: "Samir",
          rating: "4.7",
          car: "Kia Picanto",
          showRating: true,
        ),
      ],
    );
  }

  Widget _buildCancelledRides() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          'assets/no_rides.svg',
          height: 150,
          color: _greyTextColor.withOpacity(0.5),
        ),
        const SizedBox(height: 20),
        Text(
          "Aucun trajet annulé",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: _textColor,
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            "Vous n'avez annulé aucun trajet récemment",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 14, color: _greyTextColor),
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() => _currentIndex = 0);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            "Rechercher un trajet",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRideItem({
    required String status,
    required Color statusColor,
    required String from,
    required String to,
    required String date,
    required String time,
    required String price,
    required String seats,
    required String driver,
    required String rating,
    required String car,
    bool showActions = false,
    bool showRating = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(15),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      status == "Confirmé"
                          ? Icons.check_circle_outline
                          : status == "En attente"
                          ? Icons.access_time
                          : Icons.done_all,
                      color: statusColor,
                      size: 14,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      status,
                      style: GoogleFonts.poppins(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                price,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.my_location, color: _primaryColor, size: 16),
              const SizedBox(width: 8),
              Text(
                from,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: _greyTextColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "$date à $time",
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
                    Icons.person_outline,
                    size: 16,
                    color: _greyTextColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    seats,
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
            children: [
              const Icon(Icons.directions_car, size: 16, color: _greyTextColor),
              const SizedBox(width: 8),
              Text(
                car,
                style: GoogleFonts.poppins(fontSize: 12, color: _greyTextColor),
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
                    radius: 16,
                    backgroundImage: NetworkImage(
                      'https://randomuser.me/api/portraits/men/${driver == "Ahmed"
                          ? 30
                          : driver == "Mohamed"
                          ? 32
                          : 34}.jpg',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        driver,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          const SizedBox(width: 2),
                          Text(
                            rating,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: _greyTextColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              if (showActions)
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: _primaryColor),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        "Détails",
                        style: GoogleFonts.poppins(
                          color: _primaryColor,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            status == "En attente"
                                ? _primaryColor
                                : _errorColor,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        status == "En attente" ? "Accepter" : "Annuler",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                )
              else if (showRating)
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: _primaryColor),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.star_outline,
                        size: 16,
                        color: _primaryColor,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "Évaluer",
                        style: GoogleFonts.poppins(
                          color: _primaryColor,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Écran des messages
  Widget _buildMessagesScreen() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Rechercher des messages",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: _greyTextColor.withOpacity(0.3)),
              ),
              filled: true,
              fillColor: _greyTextColor.withOpacity(0.05),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: 5,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (context, index) {
              final messages = [
                {
                  "name": "Ahmed Ben Salah",
                  "message": "Bonjour, à quelle heure partons-nous demain ?",
                  "time": "10:30",
                  "unread": true,
                  "avatar": "https://randomuser.me/api/portraits/men/30.jpg",
                },
                {
                  "name": "Mohamed Ali",
                  "message": "Je serai là dans 10 minutes",
                  "time": "Hier",
                  "unread": false,
                  "avatar": "https://randomuser.me/api/portraits/men/32.jpg",
                },
                {
                  "name": "Fatma Ben Ammar",
                  "message": "Merci pour le trajet !",
                  "time": "12 juin",
                  "unread": false,
                  "avatar": "https://randomuser.me/api/portraits/women/33.jpg",
                },
                {
                  "name": "Samir Khemiri",
                  "message": "Pouvons-nous changer le point de rencontre ?",
                  "time": "10 juin",
                  "unread": true,
                  "avatar": "https://randomuser.me/api/portraits/men/34.jpg",
                },
                {
                  "name": "Support Covoiturage",
                  "message": "Votre paiement a été accepté",
                  "time": "5 juin",
                  "unread": false,
                  "avatar": "https://randomuser.me/api/portraits/lego/5.jpg",
                },
              ];
              final message = messages[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: _cardColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: badges.Badge(
                    badgeStyle: const badges.BadgeStyle(
                      badgeColor: _primaryColor,
                      padding: EdgeInsets.all(5),
                    ),
                    position: badges.BadgePosition.bottomEnd(bottom: 8, end: 8),
                    showBadge: message["unread"] as bool,
                    child: CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(
                        message["avatar"] as String,
                      ),
                    ),
                  ),
                  title: Text(
                    message["name"] as String,
                    style: GoogleFonts.poppins(
                      fontWeight:
                          message["unread"] as bool
                              ? FontWeight.w600
                              : FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    message["message"] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _greyTextColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        message["time"] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: _greyTextColor,
                        ),
                      ),
                      if (message["unread"] as bool)
                        Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: _primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  onTap:
                      () => _openChat(
                        message["name"] as String,
                        message["avatar"] as String,
                      ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Écran du profil
  Widget _buildProfileScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _primaryColor, width: 3),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://randomuser.me/api/portraits/men/32.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _primaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            "Mohamed Ali",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text(
                "4.8 (56 avis)",
                style: GoogleFonts.poppins(fontSize: 14, color: _greyTextColor),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: BorderRadius.circular(15),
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
                _buildProfileInfoItem(
                  icon: Icons.phone,
                  title: "Téléphone",
                  value: "+216 12 345 678",
                ),
                const Divider(),
                _buildProfileInfoItem(
                  icon: Icons.email,
                  title: "Email",
                  value: "mohamed.ali@example.com",
                ),
                const Divider(),
                _buildProfileInfoItem(
                  icon: Icons.credit_card,
                  title: "Moyen de paiement",
                  value: "Carte Mastercard •••• 1234",
                ),
                const Divider(),
                _buildProfileInfoItem(
                  icon: Icons.verified_user,
                  title: "Vérification",
                  value: "Compte vérifié",
                  valueColor: _successColor,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: BorderRadius.circular(15),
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
                Text(
                  "Statistiques",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(value: "124", label: "Trajets"),
                    _buildStatItem(value: "4.8", label: "Évaluation"),
                    _buildStatItem(value: "98%", label: "Ponctualité"),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Modifier le profil",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildProfileInfoItem({
    required IconData icon,
    required String title,
    required String value,
    Color valueColor = _textColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: _primaryColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: _greyTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: valueColor,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: _greyTextColor),
        ],
      ),
    );
  }

  Widget _buildStatItem({required String value, required String label}) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: _primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 12, color: _greyTextColor),
        ),
      ],
    );
  }

  // Méthodes utilitaires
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

  // Méthodes de navigation et d'action
  void _showNotifications() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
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
                    bottom: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Notifications",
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
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: 5,
                  separatorBuilder:
                      (context, index) => const Divider(height: 16),
                  itemBuilder: (context, index) {
                    final notifications = [
                      {
                        "title": "Nouveau trajet disponible",
                        "message":
                            "Un trajet de Tunis à Sousse correspond à votre recherche",
                        "icon": Icons.directions_car,
                        "color": _primaryColor,
                        "time": "10 min",
                      },
                      {
                        "title": "Rappel de trajet",
                        "message":
                            "Votre trajet vers Sfax est prévu dans 2 heures",
                        "icon": Icons.access_time,
                        "color": Colors.orange,
                        "time": "1h",
                      },
                      {
                        "title": "Paiement reçu",
                        "message": "Votre paiement de 12 TND a été reçu",
                        "icon": Icons.credit_card,
                        "color": Colors.green,
                        "time": "2h",
                      },
                      {
                        "title": "Évaluation reçue",
                        "message": "Ahmed vous a donné 5 étoiles",
                        "icon": Icons.star,
                        "color": Colors.amber,
                        "time": "1j",
                      },
                      {
                        "title": "Promotion spéciale",
                        "message": "Réduction de 20% sur votre prochain trajet",
                        "icon": Icons.local_offer,
                        "color": Colors.red,
                        "time": "2j",
                      },
                    ];
                    final notification = notifications[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: (notification["color"] as Color).withOpacity(
                            0.1,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          notification["icon"] as IconData,
                          color: notification["color"] as Color,
                        ),
                      ),
                      title: Text(
                        notification["title"] as String,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(
                        notification["message"] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: _greyTextColor,
                        ),
                      ),
                      trailing: Text(
                        notification["time"] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: _greyTextColor,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: _primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Marquer tout comme lu",
                      style: GoogleFonts.poppins(
                        color: _primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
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
                    top: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          // Réinitialiser les filtres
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
                          // Appliquer les filtres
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
            inactiveColor: _greyTextColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20),
            width: 42,
            height: 24,
          ),
        ],
      ),
    );
  }

  void _offerRide() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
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
                    bottom: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Proposer un trajet",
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
                        "Détails du trajet",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _departureController,
                        decoration: InputDecoration(
                          labelText: "Point de départ",
                          labelStyle: GoogleFonts.poppins(),
                          prefixIcon: const Icon(
                            Icons.my_location,
                            color: _primaryColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          filled: true,
                          fillColor: _greyTextColor.withOpacity(0.05),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _destinationController,
                        decoration: InputDecoration(
                          labelText: "Destination",
                          labelStyle: GoogleFonts.poppins(),
                          prefixIcon: const Icon(
                            Icons.location_on,
                            color: Colors.red,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          filled: true,
                          fillColor: _greyTextColor.withOpacity(0.05),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _dateController,
                              readOnly: true,
                              onTap: () => _selectDate(context),
                              decoration: InputDecoration(
                                labelText: "Date",
                                labelStyle: GoogleFonts.poppins(),
                                prefixIcon: const Icon(Icons.calendar_today),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _greyTextColor.withOpacity(0.3),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _greyTextColor.withOpacity(0.3),
                                  ),
                                ),
                                filled: true,
                                fillColor: _greyTextColor.withOpacity(0.05),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _timeController,
                              readOnly: true,
                              onTap: () => _selectTime(context),
                              decoration: InputDecoration(
                                labelText: "Heure",
                                labelStyle: GoogleFonts.poppins(),
                                prefixIcon: const Icon(Icons.access_time),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _greyTextColor.withOpacity(0.3),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _greyTextColor.withOpacity(0.3),
                                  ),
                                ),
                                filled: true,
                                fillColor: _greyTextColor.withOpacity(0.05),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Détails du véhicule",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _carModelController,
                        decoration: InputDecoration(
                          labelText: "Modèle de voiture",
                          labelStyle: GoogleFonts.poppins(),
                          prefixIcon: const Icon(Icons.directions_car),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          filled: true,
                          fillColor: _greyTextColor.withOpacity(0.05),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _seatsController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Nombre de places disponibles",
                          labelStyle: GoogleFonts.poppins(),
                          prefixIcon: const Icon(Icons.people_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          filled: true,
                          fillColor: _greyTextColor.withOpacity(0.05),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: "Prix par personne (TND)",
                          labelStyle: GoogleFonts.poppins(),
                          prefixIcon: const Icon(Icons.attach_money),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          filled: true,
                          fillColor: _greyTextColor.withOpacity(0.05),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Options",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildRideOption(
                        icon: Icons.ac_unit,
                        title: "Climatisation",
                        controller: _acController,
                      ),
                      _buildRideOption(
                        icon: Icons.smoking_rooms,
                        title: "Fumeur accepté",
                        controller: _smokingController,
                      ),
                      _buildRideOption(
                        icon: Icons.pets,
                        title: "Animaux acceptés",
                        controller: _animalsController,
                      ),
                      _buildRideOption(
                        icon: Icons.work_outline,
                        title: "Coffre à bagages",
                        controller: _luggageController,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: "Informations supplémentaires",
                          labelStyle: GoogleFonts.poppins(),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: _greyTextColor.withOpacity(0.3),
                            ),
                          ),
                          filled: true,
                          fillColor: _greyTextColor.withOpacity(0.05),
                        ),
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
                    top: BorderSide(color: _greyTextColor.withOpacity(0.1)),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      // Publier le trajet
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Publier le trajet",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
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

  Widget _buildRideOption({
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
            inactiveColor: _greyTextColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20),
            width: 42,
            height: 24,
          ),
        ],
      ),
    );
  }

  void _openChat(String name, String avatar) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(name: name, avatar: avatar),
      ),
    );
  }

  void _navigateToPayments() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PaymentsScreen()),
    );
  }

  void _navigateToRatings() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RatingsScreen()),
    );
  }

  void _navigateToPromotions() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PromotionsScreen()),
    );
  }

  void _navigateToHelp() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HelpScreen()),
    );
  }

  void _navigateToSettings() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsScreen()),
    );
  }

  void _logout() {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            title: Text(
              "Déconnexion",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            content: Text(
              "Êtes-vous sûr de vouloir vous déconnecter de votre compte ?",
              style: GoogleFonts.poppins(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(foregroundColor: _greyTextColor),
                child: Text("Annuler", style: GoogleFonts.poppins()),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Déconnexion et retour à l'écran de connexion
                },
                style: TextButton.styleFrom(foregroundColor: _errorColor),
                child: Text(
                  "Déconnexion",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
    );
  }
}

// Écrans supplémentaires
class SearchRideScreen extends StatelessWidget {
  const SearchRideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Écran de recherche"));
  }
}

class MyRidesScreen extends StatelessWidget {
  const MyRidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Écran de mes trajets"));
  }
}

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Écran de messages"));
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Écran de profil"));
  }
}

class ChatScreen extends StatelessWidget {
  final String name;
  final String avatar;

  const ChatScreen({super.key, required this.name, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(avatar)),
            const SizedBox(width: 10),
            Text(name),
          ],
        ),
      ),
      body: const Center(child: Text("Écran de chat")),
    );
  }
}

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Moyens de paiement")),
      body: const Center(child: Text("Écran de paiements")),
    );
  }
}

class RatingsScreen extends StatelessWidget {
  const RatingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Évaluations")),
      body: const Center(child: Text("Écran d'évaluations")),
    );
  }
}

class PromotionsScreen extends StatelessWidget {
  const PromotionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Promotions")),
      body: const Center(child: Text("Écran de promotions")),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Aide & FAQ")),
      body: const Center(child: Text("Écran d'aide")),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Paramètres")),
      body: const Center(child: Text("Écran de paramètres")),
    );
  }
}
