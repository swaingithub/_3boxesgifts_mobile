import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/services.dart';
import 'package:shimmer/shimmer.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../../features/catalog/data/favorite_service.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onAddToCart;
  final bool isGrid;
  final String heroTag;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.heroTag,
    this.onFavoriteTap,
    this.onAddToCart,
    this.isGrid = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isGrid ? double.infinity : 140,
        margin: EdgeInsets.only(left: isGrid ? 0 : 5, right: isGrid ? 0 : 5),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: product.isFeatured 
                ? AppTheme.primaryGold.withOpacity(0.4) 
                : (isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05)),
            width: product.isFeatured ? 1.5 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: product.isFeatured 
                  ? AppTheme.primaryGold.withOpacity(0.1) 
                  : AppTheme.primaryGold.withOpacity(0.03),
              blurRadius: product.isFeatured ? 15 : 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Gold line accent at the bottom
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  color: product.isFeatured ? AppTheme.primaryGold : AppTheme.primaryGold.withOpacity(0.1),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Hero(
                      tag: heroTag,
                      child: CachedNetworkImage(
                        imageUrl: product.imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Shimmer.fromColors(
                          baseColor: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
                          highlightColor: isDarkMode ? Colors.grey[700]! : Colors.grey[100]!,
                          child: Container(color: Colors.white),
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error, size: 18),
                      ),
                    ),
                  ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: ValueListenableBuilder<List<String>>(
                        valueListenable: FavoriteService().favoriteIds,
                        builder: (context, favorites, _) {
                          final isFavorite = favorites.contains(product.id);
                          return GestureDetector(
                            onTap: () {
                              HapticFeedback.mediumImpact();
                              onFavoriteTap?.call();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: (isDarkMode ? Colors.black : Colors.white).withOpacity(0.5),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isFavorite ? Icons.favorite : Icons.favorite_border, 
                                size: 14, 
                                color: isFavorite ? Colors.redAccent : (isDarkMode ? Colors.white : Colors.black),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  if (product.originalPrice != null)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE74C3C), // Luxury Red for Offer
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'OFFER',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 6,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    )
                  else if (product.isFeatured)
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGold,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'FEATURED',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 6,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  if (product.categories.isNotEmpty)
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppTheme.primaryGold.withOpacity(0.3),
                            width: 0.5,
                          ),
                        ),
                        child: Text(
                          product.categories.first.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 7,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w900, 
                      fontSize: 12,
                      letterSpacing: -0.2,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.star, size: 9, color: AppTheme.primaryGold),
                              const SizedBox(width: 2),
                              Text(
                                product.rating.toString(),
                                style: TextStyle(
                                  fontSize: 9, 
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 1),
                          if (product.originalPrice != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 1),
                              child: Text(
                                '\$${product.originalPrice!.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3), 
                                  fontWeight: FontWeight.w500, 
                                  fontSize: 8,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ),
                          Text(
                            '\$${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: AppTheme.primaryGold, 
                              fontWeight: FontWeight.w900, 
                              fontSize: 13,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          onAddToCart?.call();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: product.isFeatured ? AppTheme.primaryGold : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: AppTheme.primaryGold,
                              width: 1,
                            ),
                          ),
                          child: Icon(
                            Icons.add_shopping_cart_rounded,
                            size: 13,
                            color: product.isFeatured 
                                ? (isDarkMode ? Colors.black : Colors.white) 
                                : AppTheme.primaryGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
