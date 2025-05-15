import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PassengerRidesScreen extends StatefulWidget {
  const PassengerRidesScreen({super.key});

  @override
  State<PassengerRidesScreen> createState() => _PassengerRidesScreenState();
}

class _PassengerRidesScreenState extends State<PassengerRidesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AppAppbar(title: "Mes réservations", actions: [])),

        // title: Text(
        //   'Mes Réservations',
        //   style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        // ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF008955),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFF008955),
              indicatorWeight: 3,
              tabs: const [
                Tab(text: 'À venir'),
                Tab(text: 'En cours'),
                Tab(text: 'Terminés'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildUpcomingRides(),
                _buildOngoingRides(),
                _buildCompletedRides(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildUpcomingRides() {
  return ListView.builder(
    padding: const EdgeInsets.all(16),
    itemCount: 5,
    itemBuilder: (context, index) {
      return _buildRideCard(
        departure: 'Tunis',
        destination: 'Sousse',
        date: '15 Mars 2024',
        time: '14:30',
        price: '25 DT',
        status: 'Confirmé',
        driverName: 'Ahmed Ben Ali',
        driverRating: 4.8,
      );
    },
  );
}

Widget _buildOngoingRides() {
  return ListView.builder(
    padding: const EdgeInsets.all(16),
    itemCount: 2,
    itemBuilder: (context, index) {
      return _buildRideCard(
        departure: 'Sfax',
        destination: 'Gabès',
        date: 'Aujourd\'hui',
        time: 'En cours',
        price: '30 DT',
        status: 'En cours',
        driverName: 'Mohamed Salah',
        driverRating: 4.9,
        showTrackButton: true,
      );
    },
  );
}

Widget _buildCompletedRides() {
  return ListView.builder(
    padding: const EdgeInsets.all(16),
    itemCount: 10,
    itemBuilder: (context, index) {
      return _buildRideCard(
        departure: 'Bizerte',
        destination: 'Tunis',
        date: '10 Mars 2024',
        time: '09:00',
        price: '20 DT',
        status: 'Terminé',
        driverName: 'Sami Khedira',
        driverRating: 4.7,
        showRateButton: true,
      );
    },
  );
}

Widget _buildRideCard({
  required String departure,
  required String destination,
  required String date,
  required String time,
  required String price,
  required String status,
  required String driverName,
  required double driverRating,
  bool showTrackButton = false,
  bool showRateButton = false,
}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 16),
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Color(0xFF008955)),
              const SizedBox(width: 8),
              Text(
                departure,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(Icons.arrow_forward, color: Colors.grey),
                ),
              ),
              Text(
                destination,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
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
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Text(date, style: GoogleFonts.poppins(color: Colors.grey)),
                  const SizedBox(width: 12),
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(time, style: GoogleFonts.poppins(color: Colors.grey)),
                ],
              ),
              Text(
                price,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF008955),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://randomuser.me/api/portraits/men/32.jpg',
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    driverName,
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        driverRating.toString(),
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: _getStatusColor(status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.poppins(
                    color: _getStatusColor(status),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (showTrackButton || showRateButton)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                children: [
                  if (showTrackButton)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.location_on),
                        label: const Text('Suivre'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF008955),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  if (showRateButton)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.star),
                        label: const Text('Évaluer'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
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
  );
}

Color _getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'confirmé':
      return Colors.green;
    case 'en cours':
      return Colors.blue;
    case 'terminé':
      return Colors.grey;
    default:
      return Colors.grey;
  }
}
