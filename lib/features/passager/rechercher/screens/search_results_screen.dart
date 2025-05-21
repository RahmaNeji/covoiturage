import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:covoiturage_mobile/features/passager/reservation/screens/ride_details_screen.dart';
import 'package:covoiturage_mobile/features/passager/reservation/screens/booking_confirmation_screen.dart';

class SearchResultsScreen extends StatefulWidget {
  final String departure;
  final String destination;
  final String date;
  final String time;

  const SearchResultsScreen({
    super.key,
    required this.departure,
    required this.destination,
    required this.date,
    required this.time,
  });

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  String get departure => widget.departure;
  String get destination => widget.destination;
  String get date => widget.date;
  String get time => widget.time;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Résultats de recherche',
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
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
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: 10, // Replace with actual data
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return _buildRideCard(
                  driverName: 'Ahmed Ben Ali',
                  driverRating: 4.8,
                  price: '25 DT',
                  availableSeats: 2,
                  departureTime: '14:30',
                  context: context,
                  onTap:
                      () => _navigateToRideDetails(
                        driverName: 'Ahmed Ben Ali',
                        driverRating: 4.8,
                        price: '25 DT',
                        availableSeats: 2,
                        departureTime: '14:30',
                      ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToRideDetails({
    required String driverName,
    required double driverRating,
    required String price,
    required int availableSeats,
    required String departureTime,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => RideDetailsScreen(
              driverName: driverName,
              driverRating: driverRating,
              departure: departure,
              destination: destination,
              date: date,
              time: time,
              price: price,
              availableSeats: availableSeats,
            ),
      ),
    );
  }

  void _handleBooking({
    required String driverName,
    required String price,
    required int availableSeats,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => BookingConfirmationScreen(
              driverName: driverName,
              departure: departure,
              destination: destination,
              date: date,
              time: time,
              price: price,
              seats: availableSeats,
            ),
      ),
    );
  }

  Widget _buildRideCard({
    required String driverName,
    required double driverRating,
    required String price,
    required int availableSeats,
    required String departureTime,
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.people, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        '$availableSeats places disponibles',
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        'Départ à $departureTime',
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      () => _handleBooking(
                        driverName: driverName,
                        price: price,
                        availableSeats: availableSeats,
                      ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF008955),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Réserver',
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
      ),
    );
  }
}
