import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'saved_screen.dart';
import 'profile_screen.dart';
import 'services_screen.dart';
import 'cart_screen.dart';
import '../widgets/side_bar.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  late final List<Widget> _screens = [
    const HomeScreen(),
    const SavedScreen(),
    CartScreen(onBack: () => _onItemTapped(0)),
    const ProfileScreen(),
    const ServicesScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      drawer: const SideBar(),
      body: _screens[_selectedIndex],
      bottomNavigationBar: _selectedIndex == 2 ? null : SafeArea(
        child: Container(
          height: 64,
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          decoration: BoxDecoration(
            color: isDarkMode 
                ? Colors.black.withOpacity(0.85) 
                : Colors.white.withOpacity(0.85),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDarkMode ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.08),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_filled, 
                label: 'HOME', 
                isSelected: _selectedIndex == 0,
                onTap: () => _onItemTapped(0),
              ),
              _NavItem(
                icon: Icons.favorite_border_rounded, 
                label: 'SAVED', 
                isSelected: _selectedIndex == 1,
                onTap: () => _onItemTapped(1),
              ),
              GestureDetector(
                onTap: () => _onItemTapped(2),
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: _selectedIndex == 2 ? AppTheme.primaryGold : AppTheme.primaryGold.withOpacity(0.8),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryGold.withOpacity(_selectedIndex == 2 ? 0.6 : 0.3),
                          blurRadius: _selectedIndex == 2 ? 15 : 10,
                          offset: const Offset(0, 4),
                          spreadRadius: _selectedIndex == 2 ? 2 : -2,
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.add_shopping_cart_rounded, 
                      color: isDarkMode ? Colors.black : Colors.white, 
                      size: 20,
                    ),
                  ),
                ),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded, 
                label: 'PROFILE', 
                isSelected: _selectedIndex == 3,
                onTap: () => _onItemTapped(3),
              ),
              _NavItem(
                icon: Icons.grid_view_rounded, 
                label: 'SERVICES', 
                isSelected: _selectedIndex == 4,
                onTap: () => _onItemTapped(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon, 
    required this.label, 
    required this.isSelected, 
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryGold.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon, 
              size: 20, 
              color: isSelected ? AppTheme.primaryGold : Colors.grey,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              fontWeight: isSelected ? FontWeight.w900 : FontWeight.w500,
              letterSpacing: 0.5,
              color: isSelected ? AppTheme.primaryGold : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
