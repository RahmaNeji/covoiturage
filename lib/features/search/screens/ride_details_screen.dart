import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:covoiturage_mobile/features/search/screens/booking_confirmation_screen.dart';

class RideDetailsScreen extends StatefulWidget {
  final String driverName;
  final double driverRating;
  final String departure;
  final String destination;
  final String date;
  final String time;
  final String price;
  final int availableSeats;

  const RideDetailsScreen({
    super.key,
    required this.driverName,
    required this.driverRating,
    required this.departure,
    required this.destination,
    required this.date,
    required this.time,
    required this.price,
    required this.availableSeats,
  });

  @override
  State<RideDetailsScreen> createState() => _RideDetailsScreenState();
}

class _RideDetailsScreenState extends State<RideDetailsScreen> {
  late GoogleMapController _mapController;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            child: GoogleMap(
              onMapCreated: (controller) {
                _mapController = controller;
                // Add markers and polyline for the route
              },
              initialCameraPosition: const CameraPosition(
                target: LatLng(36.8065, 10.1815), // Default to Tunisia
                zoom: 12,
              ),
              markers: _markers,
              polylines: _polylines,
            ),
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
          // Content
          DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.65,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Handle bar
                      Center(
                        child: Container(
                          margin: const EdgeInsets.only(top: 12),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      // Driver info
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const CircleAvatar(
                                  radius: 30,
                                  backgroundImage: NetworkImage(
                                    'https://randomuser.me/api/portraits/men/32.jpg',
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.driverName,
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            size: 16,
                                            color: Colors.amber,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            widget.driverRating.toString(),
                                            style: GoogleFonts.poppins(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            '(128 avis)',
                                            style: GoogleFonts.poppins(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.message_outlined),
                                  onPressed: () {
                                    // Navigate to chat
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            // Ride details
                            _buildDetailItem(
                              icon: Icons.location_on,
                              title: 'Départ',
                              value: widget.departure,
                              color: const Color(0xFF008955),
                            ),
                            const SizedBox(height: 16),
                            _buildDetailItem(
                              icon: Icons.location_on_outlined,
                              title: 'Destination',
                              value: widget.destination,
                              color: Colors.red,
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildDetailItem(
                                    icon: Icons.calendar_today,
                                    title: 'Date',
                                    value: widget.date,
                                    color: Colors.blue,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildDetailItem(
                                    icon: Icons.access_time,
                                    title: 'Heure',
                                    value: widget.time,
                                    color: Colors.orange,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildDetailItem(
                                    icon: Icons.people,
                                    title: 'Places disponibles',
                                    value: widget.availableSeats.toString(),
                                    color: Colors.purple,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: _buildDetailItem(
                                    icon: Icons.attach_money,
                                    title: 'Prix par place',
                                    value: widget.price,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            // Additional info
                            Text(
                              'Informations supplémentaires',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildInfoChip(Icons.smoke_free, 'Non fumeur'),
                            _buildInfoChip(
                              Icons.music_note,
                              'Musique autorisée',
                            ),
                            _buildInfoChip(Icons.pets, 'Animaux non autorisés'),
                            const SizedBox(height: 24),
                            // Book button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _handleBooking,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF008955),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  'Réserver pour ${widget.price}',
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
              );
            },
          ),
        ],
      ),
    );
  }

  void _handleBooking() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => BookingConfirmationScreen(
              driverName: widget.driverName,
              departure: widget.departure,
              destination: widget.destination,
              date: widget.date,
              time: widget.time,
              price: widget.price,
              seats: 1, // Default to 1 seat, can be made configurable
            ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              value,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.poppins(color: Colors.grey[700])),
        ],
      ),
    );
  }
}
