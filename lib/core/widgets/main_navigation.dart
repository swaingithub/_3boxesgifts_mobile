import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:animations/animations.dart';
import '../theme/app_theme.dart';
import '../../features/catalog/presentation/home_screen.dart';
import '../../features/catalog/presentation/saved_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/services/presentation/services_screen.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/cart/data/cart_service.dart';
import 'package:badges/badges.dart' as badges;
import 'side_bar.dart';
import '../../features/catalog/presentation/ai_concierge_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  Offset _fabPosition = const Offset(0, 0);
  bool _isFabInitialized = false;

  late final List<Widget> _screens = [
    const HomeScreen(),
    const SavedScreen(),
    CartScreen(onBack: () => _onItemTapped(0)),
    const ProfileScreen(),
    const ServicesScreen(),
  ];

  void _onItemTapped(int index) {
    if (_selectedIndex != index) {
      HapticFeedback.lightImpact();
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cartService = CartService();

    return Scaffold(
      extendBody: true,
      drawer: const SideBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (!_isFabInitialized) {
            // Position FAB at bottom right initially, above the nav bar
            // Increased offset to 140 to account for wider 'Extended' FAB width
            _fabPosition = Offset(
              constraints.maxWidth - 140, 
              constraints.maxHeight - 160,
            );
            _isFabInitialized = true;
          }

          return Stack(
            children: [
              PageTransitionSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
                  return FadeThroughTransition(
                    animation: primaryAnimation,
                    secondaryAnimation: secondaryAnimation,
                    fillColor: Colors.transparent,
                    child: child,
                  );
                },
                child: KeyedSubtree(
                  key: ValueKey<int>(_selectedIndex),
                  child: _screens[_selectedIndex],
                ),
              ),
              Positioned(
                left: _fabPosition.dx,
                top: _fabPosition.dy,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    setState(() {
                      // Update position while respecting screen boundaries
                      double newX = _fabPosition.dx + details.delta.dx;
                      double newY = _fabPosition.dy + details.delta.dy;

                      // Constraints: keep FAB within screen bounds
                      // Adjusted 140.0 to prevent hiding on the right
                      newX = newX.clamp(16.0, constraints.maxWidth - 140.0);
                      newY = newY.clamp(kToolbarHeight, constraints.maxHeight - 120.0);

                      _fabPosition = Offset(newX, newY);
                    });
                  },
                  child: FloatingActionButton.extended(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AiConciergeScreen()),
                    ),
                    backgroundColor: AppTheme.primaryGold,
                    elevation: 10,
                    highlightElevation: 15,
                    icon: const Icon(Icons.auto_awesome_rounded, color: Colors.black, size: 18),
                    label: const Text(
                      'LUXURY AI',
                      style: TextStyle(
                        color: Colors.black, 
                        fontWeight: FontWeight.w900, 
                        fontSize: 9, 
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar: _selectedIndex == 2 ? null : SafeArea(
        child: Container(
          height: 64,
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          decoration: BoxDecoration(
            color: isDarkMode 
                ? Colors.black.withOpacity(0.9) 
                : Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDarkMode ? Colors.white.withOpacity(0.12) : Colors.black.withOpacity(0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDarkMode ? 0.4 : 0.1),
                blurRadius: 25,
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
                  child: ValueListenableBuilder<List<CartItem>>(
                    valueListenable: cartService.cartItems,
                    builder: (context, items, _) {
                      final count = items.fold(0, (sum, item) => sum + item.quantity);
                      return badges.Badge(
                        showBadge: count > 0,
                        position: badges.BadgePosition.topEnd(top: -2, end: -2),
                        badgeStyle: const badges.BadgeStyle(
                          badgeColor: Colors.white,
                          padding: EdgeInsets.all(4),
                          elevation: 5,
                        ),
                        badgeContent: Text(
                          count.toString(),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        child: AnimatedScale(
                          scale: _selectedIndex == 2 ? 1.1 : 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: Container(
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
                      );
                    },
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
          AnimatedScale(
            scale: isSelected ? 1.15 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryGold.withOpacity(0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon, 
                size: 20, 
                color: isSelected ? AppTheme.primaryGold : Colors.grey,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              fontWeight: isSelected ? FontWeight.w900 : FontWeight.w500,
              letterSpacing: 0.8,
              color: isSelected ? AppTheme.primaryGold : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
