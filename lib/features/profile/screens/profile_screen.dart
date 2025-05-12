import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:confetti/confetti.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  // App Colors
  static const _primaryColor = Color(0xFF008955);
  static const _primaryLightColor = Color(0xFFE6F5EF);
  static const _textColor = Color(0xFF2E3E5C);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _cardColor = Colors.white;
  static const _successColor = Color(0xFF4CAF50);
  static const _errorColor = Color(0xFFF44336);
  static const _backgroundColor = Color(0xFFF8F9FA);
  
  // Animation controllers
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late ConfettiController _confettiController;
  
  // Loading state
  bool _isLoading = true;
  
  // User preferences
  bool _musicAllowed = true;
  bool _smokingAllowed = false;
  bool _petsAllowed = true;
  
  // Logout state
  bool _isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    
    // Initialize animations
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
    
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 1),
    );
    
    // Start animation
    _animationController.forward();
    
    // Simulate data loading
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
      _confettiController.play();
    });
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppAppbar(
        title: "Mon Profil", 
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: _primaryColor),
            onPressed: _showSettingsBottomSheet,
          ),
        ],
      ),
      body: Stack(
        children: [
          _isLoading ? _buildShimmerLoading() : _buildProfileContent(),
          // Confetti effect
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                _primaryColor,
                Colors.white,
                _successColor,
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildShimmerLoading() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 200,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: 150,
              height: 16,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 32),
          ...List.generate(4, (index) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }
  
  Widget _buildProfileContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Column(
          children: [
            // Profile Picture Section
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: _primaryColor, width: 4),
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: _primaryColor.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://randomuser.me/api/portraits/men/32.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _showEditPhotoBottomSheet,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_primaryColor, Color(0xFF00B884)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.edit, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Name and Rating
            Text(
              "Mohamed Ali",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: _textColor,
                letterSpacing: 0.5,
              ),
            ),
            
            const SizedBox(height: 6),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _primaryLightColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        "4.8 (56 avis)",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: _textColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _primaryLightColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified, color: _successColor, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        "Vérifié",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: _successColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Personal Information Card
            _buildSectionCard(
              children: [
                _buildSectionTitle("Informations Personnelles"),
                const SizedBox(height: 12),
                _buildProfileInfoItem(
                  icon: Icons.person_outline,
                  title: "Nom complet",
                  value: "Mohamed Ali Ben Salah",
                  onTap: () => _showEditDialog("Nom complet", "Mohamed Ali Ben Salah"),
                ),
                const Divider(height: 1, indent: 40),
                _buildProfileInfoItem(
                  icon: Icons.phone_iphone,
                  title: "Téléphone",
                  value: "+216 12 345 678",
                  onTap: () => _showEditDialog("Téléphone", "+216 12 345 678"),
                ),
                const Divider(height: 1, indent: 40),
                _buildProfileInfoItem(
                  icon: Icons.email_outlined,
                  title: "Email",
                  value: "mohamed.ali@example.com",
                  onTap: () => _showEditDialog("Email", "mohamed.ali@example.com"),
                ),
                const Divider(height: 1, indent: 40),
                _buildProfileInfoItem(
                  icon: Icons.calendar_today,
                  title: "Date de naissance",
                  value: "15/08/1990",
                  onTap: () => _showDatePicker(),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Payment and Verification Card
            _buildSectionCard(
              children: [
                _buildSectionTitle("Sécurité et Paiement"),
                const SizedBox(height: 12),
                _buildProfileInfoItem(
                  icon: Icons.credit_card,
                  title: "Moyen de paiement",
                  value: "Mastercard •••• 1234",
                  trailing: Text(
                    "Modifier",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: _showPaymentOptions,
                ),
                const Divider(height: 1, indent: 40),
                _buildProfileInfoItem(
                  icon: Icons.verified_user,
                  title: "Vérification",
                  value: "Compte vérifié",
                  valueColor: _successColor,
                  onTap: _showVerificationInfo,
                ),
                const Divider(height: 1, indent: 40),
                _buildProfileInfoItem(
                  icon: Icons.lock_outline,
                  title: "Mot de passe",
                  value: "••••••••",
                  trailing: Text(
                    "Changer",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: _primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: _showChangePasswordDialog,
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Statistics Card
            _buildSectionCard(
              children: [
                _buildSectionTitle("Statistiques de Covoiturage"),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(
                      icon: Icons.car_repair,
                      value: "124",
                      label: "Trajets",
                    ),
                    _buildStatItem(
                      icon: Icons.star_border,
                      value: "4.8",
                      label: "Évaluation",
                    ),
                    _buildStatItem(
                      icon: Icons.access_time,
                      value: "98%",
                      label: "Ponctualité",
                    ),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Preferences Card
            _buildSectionCard(
              children: [
                _buildSectionTitle("Préférences"),
                const SizedBox(height: 12),
                _buildPreferenceItem(
                  icon: Icons.music_note,
                  title: "Musique pendant le trajet",
                  value: _musicAllowed ? "Autorisée" : "Non autorisée",
                  isActive: _musicAllowed,
                  onChanged: (value) {
                    setState(() {
                      _musicAllowed = value;
                    });
                    _showSnackbar(
                      value ? "Musique autorisée" : "Musique non autorisée",
                    );
                  },
                ),
                const Divider(height: 1, indent: 40),
                _buildPreferenceItem(
                  icon: Icons.smoking_rooms,
                  title: "Fumeur",
                  value: _smokingAllowed ? "Autorisé" : "Non autorisé",
                  isActive: _smokingAllowed,
                  onChanged: (value) {
                    setState(() {
                      _smokingAllowed = value;
                    });
                    _showSnackbar(
                      value ? "Fumée autorisée" : "Fumée non autorisée",
                    );
                  },
                ),
                const Divider(height: 1, indent: 40),
                _buildPreferenceItem(
                  icon: Icons.pets,
                  title: "Animaux de compagnie",
                  value: _petsAllowed ? "Autorisés" : "Non autorisés",
                  isActive: _petsAllowed,
                  onChanged: (value) {
                    setState(() {
                      _petsAllowed = value;
                    });
                    _showSnackbar(
                      value ? "Animaux autorisés" : "Animaux non autorisés",
                    );
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Edit Profile Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showEditProfileDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  // ignore: deprecated_member_use
                  shadowColor: _primaryColor.withOpacity(0.3),
                ),
                child: Text(
                  "Modifier le Profil",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _confirmLogout,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  // ignore: deprecated_member_use
                  side: BorderSide(color: _errorColor.withOpacity(0.5)),
                ),
                child: _isLoggingOut
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        "Se Déconnecter",
                        style: GoogleFonts.poppins(
                          color: _errorColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSectionCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          height: 24,
          width: 4,
          decoration: BoxDecoration(
            color: _primaryColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: _textColor,
          ),
        ),
      ],
    );
  }
  
  Widget _buildProfileInfoItem({
    required IconData icon,
    required String title,
    required String value,
    Color valueColor = _textColor,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _primaryLightColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: _primaryColor, size: 20),
            ),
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
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: valueColor,
                    ),
                  ),
                ],
              ),
            ),
            trailing ?? const Icon(Icons.chevron_right, color: _greyTextColor),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: _primaryLightColor,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _primaryColor, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: _primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12, 
            color: _greyTextColor,
          ),
        ),
      ],
    );
  }
  
  Widget _buildPreferenceItem({
    required IconData icon,
    required String title,
    required String value,
    required bool isActive,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isActive ? _primaryLightColor : Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isActive ? _primaryColor : _greyTextColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: _textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: isActive ? _successColor : _greyTextColor,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isActive,
            onChanged: onChanged,
            activeColor: _primaryColor,
            activeTrackColor: _primaryLightColor,
          ),
        ],
      ),
    );
  }
  
  void _showEditPhotoBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Changer la photo de profil",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: _textColor,
                ),
              ),
              const SizedBox(height: 20),
              _buildPhotoOption(
                icon: Icons.camera_alt,
                title: "Prendre une photo",
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Ouverture de l'appareil photo...");
                },
              ),
              _buildPhotoOption(
                icon: Icons.photo_library,
                title: "Choisir depuis la galerie",
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Ouverture de la galerie...");
                },
              ),
              _buildPhotoOption(
                icon: Icons.delete,
                title: "Supprimer la photo",
                color: Colors.red,
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Photo supprimée");
                },
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Annuler",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: _greyTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildPhotoOption({
    required IconData icon,
    required String title,
    Color color = _textColor,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: GoogleFonts.poppins(color: color),
      ),
      onTap: onTap,
    );
  }
  
  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Modifier le profil",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(
                    labelText: "Nom complet",
                    labelStyle: GoogleFonts.poppins(color: _greyTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Téléphone",
                    labelStyle: GoogleFonts.poppins(color: _greyTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Email",
                    labelStyle: GoogleFonts.poppins(color: _greyTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Annuler",
                style: GoogleFonts.poppins(color: _greyTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackbar("Profil mis à jour avec succès");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Enregistrer",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
  
  void _showSettingsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Paramètres",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: _textColor,
                ),
              ),
              const SizedBox(height: 20),
              _buildSettingsOption(
                icon: Icons.notifications_none,
                title: "Notifications",
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Paramètres de notification");
                },
              ),
              _buildSettingsOption(
                icon: Icons.language,
                title: "Langue",
                trailing: Text(
                  "Français",
                  style: GoogleFonts.poppins(
                    color: _greyTextColor,
                    fontSize: 14,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Changement de langue");
                },
              ),
              _buildSettingsOption(
                icon: Icons.dark_mode_outlined,
                title: "Mode sombre",
                trailing: Switch(
                  value: false,
                  onChanged: (value) {},
                  activeColor: _primaryColor,
                ),
                onTap: () {},
              ),
              const SizedBox(height: 20),
              _buildSettingsOption(
                icon: Icons.help_outline,
                title: "Aide et support",
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Ouverture de l'aide");
                },
              ),
              _buildSettingsOption(
                icon: Icons.privacy_tip_outlined,
                title: "Politique de confidentialité",
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Affichage des politiques");
                },
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Fermer",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: _greyTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildSettingsOption({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: _textColor),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          color: _textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing ?? const Icon(Icons.chevron_right, color: _greyTextColor),
      onTap: onTap,
    );
  }
  
  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Se déconnecter",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          content: Text(
            "Êtes-vous sûr de vouloir vous déconnecter de votre compte?",
            style: GoogleFonts.poppins(
              color: _greyTextColor,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Annuler",
                style: GoogleFonts.poppins(color: _greyTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _performLogout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _errorColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Déconnexion",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
  
  void _performLogout() async {
    setState(() {
      _isLoggingOut = true;
    });
    
    // Simulate logout process
    await Future.delayed(const Duration(seconds: 2));
    
    // In a real app, you would:
    // 1. Clear user session
    // 2. Navigate to login screen
    // 3. Reset app state
    
    setState(() {
      _isLoggingOut = false;
    });
    
    _showSnackbar("Déconnexion réussie");
  }
  
  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
  
  void _showEditDialog(String title, String currentValue) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Modifier $title",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          content: TextField(
            controller: TextEditingController(text: currentValue),
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Annuler",
                style: GoogleFonts.poppins(color: _greyTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackbar("$title mis à jour");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Enregistrer",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
  
  void _showDatePicker() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990, 8, 15),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _primaryColor,
              onPrimary: Colors.white,
              onSurface: _textColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: _primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      _showSnackbar("Date de naissance mise à jour: ${picked.day}/${picked.month}/${picked.year}");
    }
  }
  
  void _showPaymentOptions() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Moyens de paiement",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.credit_card, color: _primaryColor),
                title: Text(
                  "Mastercard •••• 1234",
                  style: GoogleFonts.poppins(),
                ),
                trailing: const Icon(Icons.check, color: _successColor),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.add_circle_outline, color: _primaryColor),
                title: Text(
                  "Ajouter une nouvelle carte",
                  style: GoogleFonts.poppins(
                    color: _primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showSnackbar("Ajout d'une nouvelle carte");
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Fermer",
                style: GoogleFonts.poppins(color: _greyTextColor),
              ),
            ),
          ],
        );
      },
    );
  }
  
  void _showVerificationInfo() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              const Icon(Icons.verified_user, color: _successColor),
              const SizedBox(width: 10),
              Text(
                "Compte vérifié",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: _textColor,
                ),
              ),
            ],
          ),
          content: Text(
            "Votre compte a été vérifié avec succès. Vous avez complété toutes les étapes de vérification nécessaires.",
            style: GoogleFonts.poppins(
              color: _greyTextColor,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Fermer",
                style: GoogleFonts.poppins(color: _primaryColor),
              ),
            ),
          ],
        );
      },
    );
  }
  
  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Changer le mot de passe",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: _textColor,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Mot de passe actuel",
                    labelStyle: GoogleFonts.poppins(color: _greyTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Nouveau mot de passe",
                    labelStyle: GoogleFonts.poppins(color: _greyTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Confirmer le nouveau mot de passe",
                    labelStyle: GoogleFonts.poppins(color: _greyTextColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Annuler",
                style: GoogleFonts.poppins(color: _greyTextColor),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _showSnackbar("Mot de passe changé avec succès");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Enregistrer",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}