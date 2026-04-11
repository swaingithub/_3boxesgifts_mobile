import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../data/product_service.dart';
import '../../../core/models/product.dart';
import '../../../core/widgets/product_skeleton.dart';
import '../../../core/widgets/product_card.dart';
import '../../../core/widgets/empty_collection_message.dart';
import 'product_details_screen.dart';

class ProductListScreen extends StatefulWidget {
  final String title;
  final String? collectionId;
  final bool showFeaturedOnly;

  const ProductListScreen({
    super.key, 
    required this.title, 
    this.collectionId,
    this.showFeaturedOnly = false,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product>? _products;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    setState(() => _isLoading = true);
    
    try {
      List<Product> products;
      if (widget.collectionId != null) {
        products = await ProductService.getCollection(collectionId: widget.collectionId!);
      } else {
        products = await ProductService.getAllProducts();
      }

      if (widget.showFeaturedOnly) {
        products = products.where((p) => p.isFeatured).toList();
      }

      if (mounted) {
        setState(() {
          _products = products;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading products: $e')),
        );
      }
    }
  }

  Future<void> _onRefresh() async {
    await _fetchProducts();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('COLLECTION UPDATED', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0, fontSize: 11)),
          backgroundColor: AppTheme.primaryGold,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title.toUpperCase(),
          style: GoogleFonts.playfairDisplay(
            color: AppTheme.primaryGold,
            fontSize: 16,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppTheme.primaryGold,
        backgroundColor: AppTheme.backgroundBlack,
        child: _isLoading 
          ? GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: 6,
              itemBuilder: (context, index) => const ProductSkeleton(isGrid: true),
            )
          : _products == null || _products!.isEmpty
            ? Stack(
                children: [
                  ListView(), // Required for RefreshIndicator to work on empty list
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: EmptyCollectionMessage(),
                    ),
                  ),
                ],
              )
            : GridView.builder(
                padding: const EdgeInsets.all(20),
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _products!.length,
                itemBuilder: (context, index) {
                  final product = _products![index];
                  final tag = 'list-${product.id}';
                  return ProductCard(
                    product: product,
                    isGrid: true,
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
    );
  }
}
