import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../data/favorite_service.dart';
import '../data/product_service.dart';
import '../../cart/data/cart_service.dart';
import '../../../core/models/product.dart';
import '../../../core/widgets/product_skeleton.dart';
import '../../../core/widgets/product_card.dart';
import 'product_details_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  List<Product>? _allProducts;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() => _isLoading = true);
    final products = await ProductService.getAllProducts();
    if (mounted) {
      setState(() {
        _allProducts = products;
        _isLoading = false;
      });
    }
  }

  Future<void> _handleRefresh() async {
    await _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SAVED GIFTS',
            style: TextStyle(letterSpacing: 2.0, fontSize: 16, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.primaryGold,
        backgroundColor: AppTheme.backgroundBlack,
        child: ValueListenableBuilder<List<String>>(
          valueListenable: FavoriteService().favoriteIds,
          builder: (context, favoriteIds, _) {
            if (_isLoading) {
              return GridView.builder(
                padding: const EdgeInsets.all(20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: 4,
                itemBuilder: (context, index) => const ProductSkeleton(isGrid: true),
              );
            }

            final savedProducts = _allProducts
                    ?.where((p) => favoriteIds.contains(p.id))
                    .toList() ??
                [];

            if (savedProducts.isEmpty) {
              return _buildEmptyState();
            }

            return GridView.builder(
              padding: const EdgeInsets.all(20),
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: savedProducts.length,
              itemBuilder: (context, index) {
                final product = savedProducts[index];
                final tag = 'saved-${product.id}';
                return ProductCard(
                  product: product,
                  isGrid: true,
                  heroTag: tag,
                  onFavoriteTap: () {
                    FavoriteService().toggleFavorite(product.id);
                  },
                  onAddToCart: () {
                    CartService().addToCart(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} added to cart'),
                        backgroundColor: AppTheme.primaryGold.withOpacity(0.9),
                      ),
                    );
                  },
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ProductDetailsScreen(product: product, heroTag: tag),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.7,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border,
                    size: 80, color: AppTheme.primaryGold.withOpacity(0.2)),
                const SizedBox(height: 24),
                const Text(
                  'Your wishlist is empty',
                  style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  'Start saving your favorite luxury gifts here.',
                  style: TextStyle(color: Colors.white.withOpacity(0.5)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
