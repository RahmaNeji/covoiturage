import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class MyRidesScreen extends StatefulWidget {
  const MyRidesScreen({super.key});

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _errorColor = Color(0xFFFF5842);
  static const _successColor = Color(0xFF4CAF50);
  static const _textColor = Color(0xFF2E3E5C);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _cardColor = Colors.white;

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
      appBar: AppAppbar(title: "Mes réservations", actions: []),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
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
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: NeverScrollableScrollPhysics(), // Empêche le swipe
              children: [
                _buildUpcomingRides(),
                _buildPastRides(),
                _buildCancelledRides(),
              ],
            ),
          ),
        ],
      ),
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
      padding: const EdgeInsets.all(15),
      children: [
        _buildRideItem(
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
        ),
        const SizedBox(height: 16),
        _buildRideItem(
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
          // ignore: deprecated_member_use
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
            // Naviguer vers l'écran de recherche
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
                  onPressed: () {
                    _showRatingDialog(
                      context,
                      driver,
                      car,
                    ); // Appel du dialog ici
                  },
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: const EdgeInsets.all(20),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            //padding: const EdgeInsets.all(24),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                    "Merci de partager votre avis pour nous aider à améliorer l’expérience du covoiturage.",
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
                                            color:
                                                index < rating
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
                                onPressed:
                                    rating == 0 || isSubmitting
                                        ? null
                                        : () async {
                                          setState(() => isSubmitting = true);
                                          await Future.delayed(
                                            const Duration(seconds: 1),
                                          );
                                          if (!mounted) return;
                                          // ignore: use_build_context_synchronously
                                          Navigator.of(context).pop();
                                          // ignore: use_build_context_synchronously
                                          ScaffoldMessenger.of(
                                            // ignore: use_build_context_synchronously
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              margin: const EdgeInsets.all(15),
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Merci pour votre retour !",
                                                          style:
                                                              GoogleFonts.poppins(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 15,
                                                              ),
                                                        ),
                                                        Text(
                                                          "Votre évaluation a été enregistrée",
                                                          style:
                                                              GoogleFonts.poppins(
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
                                        },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primaryColor,
                                  // ignore: deprecated_member_use
                                  disabledBackgroundColor: _greyTextColor
                                      // ignore: deprecated_member_use
                                      .withOpacity(0.2),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                ),
                                child:
                                    isSubmitting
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
