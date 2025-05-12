import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RideItemWidget extends StatelessWidget {

  final String status;
  final Color statusColor;
  final String from;
  final String to;
  final String date;
  final String time;
  final String price;
  final String seats;
  final String driver;
  final String rating;
  final String car;
  final bool showActions;
  final bool showRating;
  final Color _cardColor = const Color(0xFFF9F9F9);
  final Color _primaryColor = const Color(0xFF008955);
  final Color _errorColor = const Color(0xFFFF5842);
  final Color _greyTextColor = const Color(0xFF9FA5C0);
  final VoidCallback? onRatePressed;
  
  const RideItemWidget({
    super.key,
    required this.status,
    required this.statusColor,
    required this.from,
    required this.to,
    required this.date,
    required this.time,
    required this.price,
    required this.seats,
    required this.driver,
    required this.rating,
    required this.car,
    this.showActions = false,
    this.showRating = false,
    required this.onRatePressed, required Color primaryColor,
  });
  
  @override
  Widget build(BuildContext context) {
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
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
              Icon(Icons.my_location, color: _primaryColor, size: 16),
              const SizedBox(width: 8),
              Text(
                from,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward, size: 16, color: _greyTextColor),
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
                  Icon(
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
                  Icon(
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
              Icon(Icons.directions_car, size: 16, color: _greyTextColor),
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
                  onPressed:
                    onRatePressed // Appel du dialog ici
                  ,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: _primaryColor),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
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
}