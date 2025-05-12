import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class PastRidesScreen extends StatelessWidget {
  const PastRidesScreen({super.key, required Color primaryColor});

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _successColor = Color(0xFF4CAF50);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _cardColor = Color(0xFFF9F9F9);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        _buildRideItem(
          context,
          status: "Terminé",
          statusColor: _successColor,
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
          onRatePressed: () {
            _showRatingDialog(
              context,
              "Ali",
              "Hyundai i20",
            );
          },
        ),
        const SizedBox(height: 16),
        _buildRideItem(
          context,
          status: "Terminé",
          statusColor: _successColor,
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
          onRatePressed: () {
            _showRatingDialog(
              context,
              "Samir",
              "Kia Picanto",
            );
          },
        ),
      ],
    );
  }

  Widget _buildRideItem(
    BuildContext context, {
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
    bool showRating = false,
    VoidCallback? onRatePressed,
  }) {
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
              const Icon(Icons.location_on_outlined, color: Colors.red, size: 16),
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
                  Icon(Icons.calendar_today, size: 16, color: _greyTextColor),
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
                  Icon(Icons.person_outline, size: 16, color: _greyTextColor),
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
                      'https://randomuser.me/api/portraits/men/${driver == "Ahmed" ? 30 : driver == "Mohamed" ? 32 : 34}.jpg',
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
              if (showRating)
                OutlinedButton(
                  onPressed: onRatePressed,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: _primaryColor),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star_outline, size: 16, color: _primaryColor),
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

  void _showRatingDialog(
    BuildContext context,
    String driverName,
    String carModel,
  ) {
    int rating = 0;
    bool isSubmitting = false;
    final TextEditingController commentController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          insetPadding: const EdgeInsets.all(20),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: StatefulBuilder(
              builder: (context, setState) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      // Header with title and close button
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: _primaryColor,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                          ),
                          boxShadow: [
                            BoxShadow(
                              // ignore: deprecated_member_use
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Évaluer votre trajet",
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 25),
                              color: Colors.white,
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),

                      // Dialog content
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Driver Info
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                // ignore: deprecated_member_use
                                color: _primaryColor.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundImage: NetworkImage(
                                      'https://randomuser.me/api/portraits/men/${driverName == "Ahmed"
                                          ? 30
                                          : driverName == "Mohamed"
                                          ? 32
                                          : 34}.jpg',
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        driverName,
                                        style: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        carModel,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: _greyTextColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Rating Section
                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    "Comment était votre trajet ?",
                                    style: GoogleFonts.poppins(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Merci de partager votre avis pour nous aider à améliorer l'expérience du covoiturage.",
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: _greyTextColor,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 10),

                                  // Star Rating
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(5, (index) {
                                      return GestureDetector(
                                        onTap: () {
                                          HapticFeedback.lightImpact();
                                          setState(() => rating = index + 1);
                                        },
                                        child: AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 200,
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 4,
                                          ),
                                          child: Icon(
                                            Icons.star_rounded,
                                            size: 40,
                                            color: index < rating
                                                ? const Color(0xFFFFC107)
                                                : const Color(0xFFE0E0E0),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                  const SizedBox(height: 8),
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: Text(
                                      rating == 0
                                          ? ''
                                          : [
                                              'Médiocre',
                                              'Passable',
                                              'Bien',
                                              'Super',
                                              'Exceptionnel',
                                            ][rating - 1],
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: _primaryColor,
                                      ),
                                      key: ValueKey<int>(rating),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Comment Section
                            Text(
                              "Ajouter un commentaire (optionnel)",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: commentController,
                              maxLines: 3,
                              decoration: InputDecoration(
                                hintText:
                                    "Décrivez votre expérience\n(facultatif)...",
                                hintStyle: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: _greyTextColor,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    // ignore: deprecated_member_use
                                    color: _greyTextColor.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: _primaryColor,
                                    width: 1.5,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.all(16),
                              ),
                              style: GoogleFonts.poppins(fontSize: 14),
                            ),

                            const SizedBox(height: 20),

                            // Submit Button
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: rating == 0 || isSubmitting
                                    ? null
                                    : () async {
                                        setState(() => isSubmitting = true);
                                        await Future.delayed(
                                            const Duration(seconds: 1));
                                        
                                        try {
                                          // ignore: use_build_context_synchronously
                                          Navigator.of(context).pop();
                                          // ignore: use_build_context_synchronously
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              behavior: SnackBarBehavior.floating,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              margin: const EdgeInsets.all(15),
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 20,
                                                vertical: 10,
                                              ),
                                              backgroundColor: _successColor,
                                              content: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.check_circle_outlined,
                                                    color: Colors.white,
                                                    size: 26,
                                                  ),
                                                  const SizedBox(width: 16),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          "Merci pour votre retour !",
                                                          style: GoogleFonts.poppins(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 15,
                                                          ),
                                                        ),
                                                        Text(
                                                          "Votre évaluation a été enregistrée",
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        } catch (e) {
                                          // Handle error if context is no longer valid
                                        }
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primaryColor,
                                  disabledBackgroundColor:
                                      // ignore: deprecated_member_use
                                      _greyTextColor.withOpacity(0.2),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                ),
                                child: isSubmitting
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 3,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text(
                                        "Envoyer l'évaluation",
                                        style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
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
            ),
          ),
        );
      },
    );
  }
}