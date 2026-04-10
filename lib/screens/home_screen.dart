import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/gift_service.dart';
import '../models/product.dart';
import '../widgets/product_skeleton.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';
import 'notification_screen.dart';
import '../widgets/side_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product>? _products;
  bool _isInitialLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Luxury delay for smooth appearance
    await Future.delayed(const Duration(milliseconds: 1500));
    final products = await GiftService.fetchGifts();
    if (mounted) {
      setState(() {
        _products = products;
        _isInitialLoading = false;
      });
    }
  }

  Future<void> _onRefresh() async {
    // Core Logic: Fetch fresh data from GiftService
    final refreshedProducts = await GiftService.fetchGifts();
    
    if (mounted) {
      setState(() {
        _products = refreshedProducts;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_outline, color: AppTheme.primaryGold, size: 20),
              const SizedBox(width: 12),
              const Text(
                'LUXURY CATALOG UPDATED',
                style: TextStyle(
                  color: AppTheme.primaryGold, 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          backgroundColor: AppTheme.backgroundBlack.withOpacity(0.95),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          margin: const EdgeInsets.all(20),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: AppTheme.primaryGold.withOpacity(0.2)),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideBar(),
      appBar: AppBar(
        toolbarHeight: 56,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded, color: AppTheme.primaryGold),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.translate(
              offset: const Offset(0, -1.5),
              child: Text(
                '3',
                style: GoogleFonts.playfairDisplay(
                  color: AppTheme.primaryGold,
                  fontWeight: FontWeight.w900,
                  fontSize: 18, // Slightly larger for better balance
                ),
              ),
            ),
            Text(
              'BOXES GIFTS',
              style: GoogleFonts.playfairDisplay(
                color: AppTheme.primaryGold,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
                fontSize: 16,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: AppTheme.primaryGold),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppTheme.primaryGold),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const NotificationScreen()),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppTheme.primaryGold,
        backgroundColor: AppTheme.backgroundBlack,
        displacement: 20,
        edgeOffset: 0,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeroBanner(),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 6),
                child: SectionHeader(title: 'Curated Collections'),
              ),
              SizedBox(
                height: 210,
                child: _isInitialLoading 
                  ? ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      itemBuilder: (context, index) => const ProductSkeleton(),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      scrollDirection: Axis.horizontal,
                      itemCount: _products?.length ?? 0,
                      itemBuilder: (context, index) {
                        final product = _products![index];
                        final tag = 'curated-${product.id}';
                        return ProductCard(
                          product: product,
                          heroTag: tag,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailsScreen(
                                product: product,
                                heroTag: tag,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: SectionHeader(title: 'Luxury Categories'),
              ),
              const CategorySelector(),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: SectionHeader(title: 'Featured Gifts'),
              ),
              _isInitialLoading 
                ? GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) => const ProductSkeleton(isGrid: true),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: (_products ?? []).where((p) => p.isFeatured).length,
                    itemBuilder: (context, index) {
                      final featuredProducts = (_products ?? []).where((p) => p.isFeatured).toList();
                      final product = featuredProducts[index];
                      final tag = 'featured-${product.id}';
                      return ProductCard(
                        product: product,
                        isGrid: true,
                        heroTag: tag,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailsScreen(product: product, heroTag: tag),
                          ),
                        ),
                      );
                    },
                  ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title.toUpperCase(),
          style: Theme.of(
            context,
          ).textTheme.displayMedium?.copyWith(fontSize: 14, letterSpacing: 0.8),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'VIEW ALL',
            style: TextStyle(color: AppTheme.primaryGold, fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppTheme.darkGold, AppTheme.primaryGold],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            bottom: -10,
            child: Icon(
              Icons.card_giftcard,
              size: 140,
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'The Art of Gifting',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppTheme.backgroundBlack,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Exclusively curated for the discerning',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.backgroundBlack.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.backgroundBlack,
                    foregroundColor: AppTheme.primaryGold,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                  ),
                  child: const Text('EXPLORE NOW', style: TextStyle(fontSize: 11)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CategorySelector extends StatelessWidget {
  const CategorySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Luxury',
      'Jewellery',
      'Candles',
      'Gifts',
      'Celebration',
      'Accessories',
    ];
    return SizedBox(
      height: 34,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = index == 0;
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.primaryGold
                  : Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? Colors.transparent
                    : (Theme.of(context).brightness == Brightness.dark
                          ? Colors.white.withOpacity(0.04)
                          : Colors.black.withOpacity(0.04)),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              categories[index].toUpperCase(),
              style: TextStyle(
                color: isSelected
                    ? (Theme.of(context).brightness == Brightness.dark
                          ? Colors.black
                          : Colors.white)
                    : (Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black),
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                fontSize: 10,
                letterSpacing: 0.5,
              ),
            ),
          );
        },
      ),
    );
  }
}
