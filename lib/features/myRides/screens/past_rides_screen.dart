import 'package:covoiturage_mobile/features/myRides/widgets/ride_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class PastRidesScreen extends StatelessWidget {
  const PastRidesScreen({super.key, required Color primaryColor});

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _successColor = Color(0xFF4CAF50);
  static const _greyTextColor = Color(0xFF9FA5C0);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(15),
      children: [
        RideItemWidget(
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
          primaryColor: _primaryColor,
          onRatePressed: () {
            _showRatingDialog(
              context,
              "Ali",
              "Hyundai i20",
            );
          },
        ),
        const SizedBox(height: 16),
        RideItemWidget(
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
          primaryColor: _primaryColor,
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