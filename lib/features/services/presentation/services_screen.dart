import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  Future<void> _handleRefresh() async {
    // Simulate luxury delay for refresh
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        // Refresh logic would go here
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('BOUTIQUE SERVICES UPDATED', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0, fontSize: 11)),
          backgroundColor: AppTheme.primaryGold,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.only(bottom: 100, left: 20, right: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.primaryGold,
        backgroundColor: AppTheme.backgroundBlack,
        displacement: 40,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            // Elegant Floating Header
            SliverAppBar(
              expandedHeight: 100,
              floating: true,
              pinned: true,
              elevation: 0,
              backgroundColor: Theme.of(context).colorScheme.surface.withOpacity(0.9),
              flexibleSpace: FlexibleSpaceBar(
                title: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'BOUTIQUE',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      'CURATED SERVICES',
                      style: TextStyle(
                        fontSize: 8,
                        letterSpacing: 3,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryGold,
                      ),
                    ),
                  ],
                ),
                centerTitle: true,
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 10, 24, 0),
                child: Column(
                  children: [
                    // Featured Concierge Banner (Unique Design)
                    _buildFeaturedConcierge(context),
                    const SizedBox(height: 24),
                    
                    // Membership Tier Visualizer
                    _buildMembershipProgress(context),
                    const SizedBox(height: 32),
                    
                    _buildSectionLabel('EXCLUSIVE ACCESS'),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Asymmetric Grid for other services
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 120),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.3, // Wider for a more modern look
                ),
                delegate: SliverChildListDelegate([
                  const _ServiceCard(
                    icon: Icons.inventory_2_outlined,
                    title: 'BESPOKE BOX',
                    subtitle: 'Custom Packaging',
                  ),
                  const _ServiceCard(
                    icon: Icons.psychology_alt_outlined,
                    title: 'GIFT FINDER',
                    subtitle: 'AI Consultant',
                  ),
                  const _ServiceCard(
                    icon: Icons.business_center_outlined,
                    title: 'CORPORATE',
                    subtitle: 'Bulk Solutions',
                  ),
                  const _ServiceCard(
                    icon: Icons.edit_calendar_outlined,
                    title: 'BOOKING',
                    subtitle: 'Boutique Visit',
                  ),
                  const _ServiceCard(
                    icon: Icons.menu_book_outlined,
                    title: 'JOURNAL',
                    subtitle: 'Art of Giving',
                  ),
                  const _ServiceCard(
                    icon: Icons.help_outline_rounded,
                    title: 'SUPPORT',
                    subtitle: '24/7 Aide',
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedConcierge(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.primaryGold.withOpacity(0.3)),
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000'),
          fit: BoxFit.cover,
          opacity: 0.4,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryGold.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGold,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'ELITE ONLY',
                        style: TextStyle(color: Colors.black, fontSize: 8, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'GOLD CONCIERGE',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Your 24/7 personal gifting specialist',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white.withOpacity(0.7),
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMembershipProgress(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primaryGold.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'YOUR PROGRESS',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
              ),
              Text(
                '750 / 1000 PTS',
                style: TextStyle(fontSize: 9, color: AppTheme.primaryGold, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: 0.75,
              minHeight: 6,
              backgroundColor: AppTheme.primaryGold.withOpacity(0.1),
              color: AppTheme.primaryGold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Keep gifting to unlock "Diamond Elite" status',
            style: TextStyle(fontSize: 9, color: Colors.grey.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w900,
          color: AppTheme.primaryGold.withOpacity(0.5),
          letterSpacing: 2,
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isPremium;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPremium 
              ? AppTheme.primaryGold.withOpacity(0.5) 
              : (isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
          width: isPremium ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isPremium 
                ? AppTheme.primaryGold.withOpacity(0.08) 
                : Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isPremium ? AppTheme.primaryGold.withOpacity(0.1) : Colors.grey.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: isPremium ? AppTheme.primaryGold : Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                    color: isPremium ? AppTheme.primaryGold : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 8,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
