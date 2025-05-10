// import 'package:covoiturage_mobile/core/widgets/app_navigation.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class EnableLocationScreen extends StatefulWidget {
//   const EnableLocationScreen({super.key});

//   @override
//   State<EnableLocationScreen> createState() => _EnableLocationScreenState();
// }

// class _EnableLocationScreenState extends State<EnableLocationScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     )..forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _goToHome(BuildContext context) {
//     Navigator.pushReplacement(
//       context,
//       PageRouteBuilder(
//         pageBuilder:
//             (context, animation, secondaryAnimation) => const AppNavigation(),
//         transitionsBuilder: (context, animation, secondaryAnimation, child) {
//           var begin = const Offset(1.0, 0.0);
//           var end = Offset.zero;
//           var curve = Curves.easeInOut;
//           var tween = Tween(
//             begin: begin,
//             end: end,
//           ).chain(CurveTween(curve: curve));
//           var offsetAnimation = animation.drive(tween);
//           return SlideTransition(position: offsetAnimation, child: child);
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           // Image de fond (carte)
//           Image.asset('assets/carte.png', fit: BoxFit.cover),

//           // Contenu par-dessus
//           SafeArea(
//             child: Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 24,
//                     vertical: 32,
//                   ),
//                   decoration: BoxDecoration(
//                     // ignore: deprecated_member_use
//                     color: Colors.white.withOpacity(0.95),
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         // ignore: deprecated_member_use
//                         color: Colors.black.withOpacity(0.06),
//                         blurRadius: 20,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // Icône animée
//                       ScaleTransition(
//                         scale: CurvedAnimation(
//                           parent: _controller,
//                           curve: Curves.easeOutBack,
//                         ),
//                         child: Container(
//                           padding: const EdgeInsets.all(20),
//                           decoration: const BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: Color(0xFFE5F8F0),
//                           ),
//                           child: const Icon(
//                             Icons.my_location_outlined,
//                             color: Color(0xFF008955),
//                             size: 50,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),

//                       // Titre
//                       Text(
//                         "Enable Your Location",
//                         textAlign: TextAlign.center,
//                         style: GoogleFonts.poppins(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w700,
//                           color: const Color(0xFF008955),
//                           height: 1.3,
//                         ),
//                       ),
//                       const SizedBox(height: 10),

//                       // Description
//                       Text(
//                         "Enable your location to discover ride requests around you and enhance your carpooling experience.",
//                         textAlign: TextAlign.center,
//                         style: GoogleFonts.poppins(
//                           fontSize: 15,
//                           color: Colors.grey[700],
//                           height: 1.5,
//                         ),
//                       ),
//                       const SizedBox(height: 20),

//                       // Bouton "Use my location"
//                       SizedBox(
//                         width: double.infinity,
//                         child: ElevatedButton(
//                           onPressed: () => _goToHome(context),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF008955),
//                             padding: const EdgeInsets.symmetric(vertical: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(14),
//                             ),
//                             elevation: 5,
//                             // ignore: deprecated_member_use
//                             shadowColor: const Color(
//                               0xFF008955,
//                               // ignore: deprecated_member_use
//                             ).withOpacity(0.4),
//                           ),
//                           child: Text(
//                             "Use My Location",
//                             style: GoogleFonts.poppins(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),

//                       // Lien "Skip for now"
//                       TextButton(
//                         onPressed: () => _goToHome(context),
//                         child: Text(
//                           "Skip for Now",
//                           style: GoogleFonts.poppins(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: const Color(0xFF008955),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
