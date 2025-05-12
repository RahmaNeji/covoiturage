import 'package:covoiturage_mobile/features/myRides/widgets/ride_item_widget.dart';
import 'package:flutter/material.dart';

class UpcomingRidesScreen extends StatelessWidget {
  const UpcomingRidesScreen({super.key, required Color primaryColor});

  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);


  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        RideItemWidget(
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
          primaryColor: _primaryColor, onRatePressed: () {  },
        ),
        const SizedBox(height: 16),
        RideItemWidget(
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
          showActions: true, onRatePressed: () {  }, primaryColor: _primaryColor,
        ),
      ],
    );
  }
}