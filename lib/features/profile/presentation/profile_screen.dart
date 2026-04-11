import 'package:_3boxesgifts_mobile/features/notifications/presentation/notification_screen.dart';
import 'package:_3boxesgifts_mobile/features/profile/presentation/account_info_screen.dart';
import 'package:_3boxesgifts_mobile/features/profile/presentation/order_history_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/data/auth_service.dart';
import '../../auth/presentation/auth_screen.dart';
import '../data/profile_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? _userName;
  String? _userType = 'CLIENT';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    final token = await AuthService.getToken();
    if (token != null) {
      final profile = await ProfileService.getProfile(token);
      if (profile != null && mounted) {
        setState(() {
          _userName = '${profile['firstName'] ?? ''} ${profile['lastName'] ?? ''}'.trim();
          if (_userName!.isEmpty) _userName = 'Luxury User';
          _isLoading = false;
        });
        return;
      }
    }
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Adaptive Sliver App Bar
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: Theme.of(context).colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: isDarkMode 
                              ? [const Color(0xFF1A1A1A), AppTheme.backgroundBlack]
                              : [const Color(0xFFFDFBF7), AppTheme.backgroundWhite],
                        ),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.primaryGold,
                          ),
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                            child: Icon(
                              Icons.person_outline_rounded,
                              size: 40,
                              color: isDarkMode ? const Color.fromRGBO(255, 255, 255, 0.384) : Colors.black38,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _isLoading 
                          ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primaryGold))
                          : Text(
                              _userName ?? 'Distinguished Patron',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                        Text(
                          'PREMIUM $_userType SINCE 2024',
                          style: const TextStyle(
                            fontSize: 9,
                            letterSpacing: 2.0,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryGold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Profile Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Elite Membership Card
                  // _buildMembershipCard(isDarkMode),
                  const SizedBox(height: 24),
                  // Stats Row
                  // const Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //   children: [
                  //     _StatItem(label: 'ORDERS', value: '12'),
                  //     _StatItem(label: 'WISH BOX', value: '08'),
                  //     _StatItem(label: 'POINTS', value: '1.2k'),
                  //   ],
                  // ),
                  // const SizedBox(height: 32),
                  // Grouped Settings
                  _buildSectionHeader('PERSONAL ACCOUNT'),
                  _buildProfileTile(context, Icons.person_outline_rounded, 'Account Details', 'Manage your elite profile', 
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AccountInfoScreen())
                  )),
                  _buildProfileTile(context, Icons.shopping_bag_outlined, 'Order History', 'Track your luxury orders',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderHistoryScreen())),
                  ),
                  _buildProfileTile(context, Icons.notifications_none_rounded, 'Notifications', 'Exclusive drops & updates',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationScreen())),
                  ),
                  const SizedBox(height: 24),
                  _buildSectionHeader('PREFERENCES'),
                  _buildProfileTile(context, Icons.credit_card_rounded, 'Payment Methods', 'Secure luxury transactions'),
                  _buildProfileTile(context, Icons.location_on_outlined, 'Delivery Addresses', 'Manage your shipping points'),
                  _buildProfileTile(context, Icons.settings_outlined, 'Security', 'Biometric & Data privacy'),
                  const SizedBox(height: 48),
                  TextButton.icon(
                    onPressed: () async {
                      await AuthService.logout();
                      if (context.mounted) {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => const AuthScreen()),
                          (route) => false,
                        );
                      }
                    },
                    icon: const Icon(Icons.logout_rounded, size: 16, color: Colors.grey),
                    label: const Text(
                      'LOG OUT OF ALL DEVICES',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // Space for floating bottom nav
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildMembershipCard(bool isDarkMode) {
  //   return Container(
  //     width: double.infinity,
  //     height: 140,
  //     padding: const EdgeInsets.all(20),
  //     decoration: BoxDecoration(
  //       color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.black,
  //       borderRadius: BorderRadius.circular(20),
  //       boxShadow: [
  //         BoxShadow(
  //           color: AppTheme.primaryGold.withOpacity(0.1),
  //           blurRadius: 20,
  //           offset: const Offset(0, 10),
  //         ),
  //       ],
  //       border: Border.all(
  //         color: AppTheme.primaryGold.withOpacity(0.2),
  //         width: 0.5,
  //       ),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text(
  //               'ELITE LOYALTY',
  //               style: GoogleFonts.inter(
  //                 color: AppTheme.primaryGold,
  //                 fontSize: 10,
  //                 fontWeight: FontWeight.w900,
  //                 letterSpacing: 2,
  //               ),
  //             ),
  //             const Icon(Icons.qr_code_2_rounded, color: AppTheme.primaryGold, size: 28),
  //           ],
  //         ),
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Text(
  //               '3BOXES-7712-4409',
  //               style: GoogleFonts.sourceCodePro(
  //                 color: Colors.white,
  //                 fontSize: 14,
  //                 letterSpacing: 3,
  //               ),
  //             ),
  //             const SizedBox(height: 4),
  //             Row(
  //               children: [
  //                 const Icon(Icons.stars_rounded, color: AppTheme.primaryGold, size: 10),
  //                 const SizedBox(width: 4),
  //                 Text(
  //                   'GOLD LEVEL STATUS',
  //                   style: TextStyle(
  //                     color: Colors.white.withOpacity(0.5),
  //                     fontSize: 8,
  //                     fontWeight: FontWeight.bold,
  //                     letterSpacing: 1,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
            color: AppTheme.primaryGold,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile(BuildContext context, IconData icon, String title, String subtitle, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.primaryGold.withOpacity(0.05),
            width: 1,
          ),
        ),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primaryGold.withOpacity(0.05),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: AppTheme.primaryGold),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.withOpacity(0.7),
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, size: 18, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
