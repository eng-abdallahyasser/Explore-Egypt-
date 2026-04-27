import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/profile_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/routes/app_routes.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 86),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 13),
                        Text(
                          "Ahmed Hassan",
                          style: GoogleFonts.poppins(
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 0),
                        Text(
                          "View and edit your profile",
                          style: GoogleFonts.montserrat(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 105,
                      height: 105,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: Image.asset('assets/images/avatar.png').image,
                          fit: BoxFit.cover,
                        ),
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 56),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      _buildMenuItem("Change password", Icons.lock_outline),
                      _buildMenuItem(
                        "Travel agent",
                        Icons.headset_mic_outlined,
                      ),
                      _buildMenuItem(
                        "Ticket history",
                        Icons.confirmation_number_outlined,
                      ),
                      _buildMenuItem("Payment", Icons.credit_card_outlined),
                      _buildMenuItem("Help Center", Icons.help_outline),
                      _buildMenuItem("Setting", Icons.settings_outlined),
                      _buildMenuItem(
                        "Logout",
                        Icons.logout,
                        color: Colors.redAccent,
                        onTap: () => controller.logout(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _buildBottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    String title,
    IconData icon, {
    VoidCallback? onTap,
    Color color = Colors.black,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.montserrat(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: color,
                  ),
                ),
                Icon(
                  icon,
                  color: color == Colors.black
                      ? const Color(0xFFDFE6E9)
                      : color.withOpacity(0.5),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 2,
          width: double.infinity,
          color: const Color(0xFFDFE6E9),
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 97,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(AppRoutes.HOME, "Home", Icons.home_outlined),
                _buildNavItem("", "Notification", Icons.notifications_none),
                _buildNavItem(AppRoutes.PROFILE, "Account", Icons.person),
              ],
            ),
            const Spacer(),
            Container(
              height: 5,
              width: 134,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String route, String label, IconData icon) {
    final isSelected =
        Get.currentRoute == route || (route == AppRoutes.PROFILE);
    return GestureDetector(
      onTap: () {
        if (route.isNotEmpty && Get.currentRoute != route) {
          Get.offAllNamed(route);
        }
      },
      child: Column(
        children: [
          Icon(
            icon,
            color: isSelected
                ? AppColors.primary
                : Colors.black.withOpacity(0.5),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: 14,
              color: isSelected
                  ? AppColors.primary
                  : Colors.black.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
