import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../../features/auth/data/auth_service.dart';
import '../../features/profile/data/profile_service.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  String? _userName;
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

    return Drawer(
      backgroundColor: isDarkMode ? AppTheme.backgroundBlack : AppTheme.backgroundWhite,
      child: Column(
        children: [
          // Drawer Header with Profile
          Container(
            padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDarkMode 
                    ? [const Color(0xFF1E1E1E), AppTheme.backgroundBlack]
                    : [const Color(0xFFF8F3E9), AppTheme.backgroundWhite],
              ),
              border: Border(
                top: BorderSide(
                  color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                ),
                bottom: BorderSide(
                  color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primaryGold,
                  ),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                    child: Icon(
                      Icons.person_outline_rounded,
                      size: 30,
                      color: isDarkMode ? Colors.white38 : Colors.black38,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _isLoading 
                        ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primaryGold))
                        : Text(
                            (_userName == null || _userName!.isEmpty) ? 'Distinguished Patron' : _userName!,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                      Text(
                        'Elite Member • 1,240 pts',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.primaryGold,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Drawer Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              children: [
                const _DrawerHeaderLabel(label: 'BOUTIQUE SERVICES'),
                _DrawerItem(
                  icon: Icons.auto_awesome_outlined, 
                  label: 'PERSONAL CONCIERGE', 
                  isPremium: true,
                ),
                _DrawerItem(
                  icon: Icons.inventory_2_outlined, 
                  label: 'BESPOKE PACKAGING',
                  isPremium: true,
                ),
                const _DrawerItem(icon: Icons.psychology_alt_outlined, label: 'GIFT FINDER QUIZ'),
                const _DrawerItem(icon: Icons.business_center_outlined, label: 'CORPORATE SOLUTIONS'),
                
                const SizedBox(height: 16),
                const _DrawerHeaderLabel(label: 'YOUR ACCOUNT'),
                const _DrawerItem(icon: Icons.shopping_bag_outlined, label: 'MY ORDERS'),
                const _DrawerItem(icon: Icons.notifications_none_rounded, label: 'NOTIFICATIONS', hasBadge: true),
                const _DrawerItem(icon: Icons.card_giftcard_outlined, label: 'MY GIFT BOXES'),
                const _DrawerItem(icon: Icons.location_on_outlined, label: 'DELIVERY ADRESSES'),
                
                Divider(
                  height: 40,
                  indent: 24,
                  endIndent: 24,
                  color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                ),
                const _DrawerItem(icon: Icons.settings_outlined, label: 'SETTINGS'),
                const _DrawerItem(icon: Icons.help_outline_rounded, label: 'SUPPORT'),
              ],
            ),
          ),

          // Bottom Logout
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              width: double.infinity,
              height: 48,
              decoration: BoxDecoration(
                border: Border.all(
                  color: isDarkMode ? Colors.white10 : Colors.black12,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout_rounded, color: Colors.grey, size: 18),
                label: const Text(
                  'LOGOUT',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

class _DrawerHeaderLabel extends StatelessWidget {
  final String label;
  const _DrawerHeaderLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: Text(
        label,
        style: TextStyle(
          color: AppTheme.primaryGold.withOpacity(0.5),
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 2,
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool hasBadge;
  final bool isPremium;

  const _DrawerItem({
    required this.icon, 
    required this.label, 
    this.hasBadge = false,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: isPremium ? const EdgeInsets.symmetric(horizontal: 16, vertical: 4) : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: isPremium ? AppTheme.primaryGold.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isPremium ? Border.all(color: AppTheme.primaryGold.withOpacity(0.3)) : null,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
        dense: true,
        leading: Stack(
          children: [
            Icon(
              icon, 
              size: 18, 
              color: isPremium ? AppTheme.primaryGold : Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
            if (hasBadge)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryGold,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isPremium ? FontWeight.w900 : FontWeight.w700,
            letterSpacing: 1.0,
            color: isPremium ? AppTheme.primaryGold : Theme.of(context).colorScheme.onSurface.withOpacity(0.9),
          ),
        ),
        onTap: () {},
      ),
    );
  }
}
