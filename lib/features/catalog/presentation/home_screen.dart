import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../data/gift_service.dart';
import '../data/product_service.dart';
import '../data/favorite_service.dart';
import '../../cart/data/cart_service.dart';
import '../../../core/models/product.dart';
import '../../../core/widgets/product_skeleton.dart';
import '../../../core/widgets/product_card.dart';
import '../../../core/widgets/empty_collection_message.dart';
import 'product_details_screen.dart';
import '../../notifications/presentation/notification_screen.dart';
import 'product_list_screen.dart';
import 'collections_screen.dart';
import 'ai_concierge_screen.dart';
import '../../../core/widgets/side_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product>? _allProducts;
  List<Product>? _filteredProducts;
  List<Product>? _trendingProducts;
  List<Map<String, dynamic>>? _collections;
  bool _isInitialLoading = true;
  bool _isFiltering = false;
  bool _isSearching = false;
  String _selectedCategoryId = 'All';
  String _selectedCategoryTitle = 'All';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Luxury delay for smooth appearance
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Fetch both collections and products
    final results = await Future.wait([
      ProductService.getCollections(),
      ProductService.getAllProducts(),
    ]);

    if (mounted) {
      setState(() {
        _collections = results[0] as List<Map<String, dynamic>>;
        _allProducts = results[1] as List<Product>;
        _trendingProducts = _allProducts!.where((p) => p.isFeatured).toList();
        _filteredProducts = _allProducts;
        _isInitialLoading = false;
      });
    }
  }

  void _performSearch(String query) {
    if (_allProducts == null) return;
    
    setState(() {
      if (query.isEmpty) {
        if (_selectedCategoryId == 'All') {
          _filteredProducts = _allProducts;
        } else {
          // Re-apply category filter if query is empty
          _isFiltering = true;
          _applyCategoryFilter();
        }
        _trendingProducts = _allProducts!.where((p) => p.isFeatured).toList();
      } else {
        final queryLower = query.toLowerCase();
        _filteredProducts = _allProducts!.where((p) {
          return p.name.toLowerCase().contains(queryLower) || 
                 (p.description?.toLowerCase().contains(queryLower) ?? false);
        }).toList();
        
        _trendingProducts = _allProducts!.where((p) {
          return p.isFeatured && (p.name.toLowerCase().contains(queryLower) || 
                 (p.description?.toLowerCase().contains(queryLower) ?? false));
        }).toList();
      }
    });
  }

  Future<void> _applyCategoryFilter() async {
    List<Product> products;
    if (_selectedCategoryId == 'All') {
      products = _allProducts ?? await ProductService.getAllProducts();
    } else {
      products = await ProductService.getCollection(collectionId: _selectedCategoryId);
    }

    if (mounted) {
      setState(() {
        _filteredProducts = products;
        _isFiltering = false;
      });
    }
  }

  Future<void> _onRefresh() async {
    final refreshedProducts = await ProductService.getAllProducts();
    if (mounted) {
      setState(() {
        _trendingProducts = refreshedProducts.where((p) => p.isFeatured).toList();
        _filteredProducts = refreshedProducts;
      });
    }
  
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideBar(),
      appBar: AppBar(
          toolbarHeight: 56,
          leading: _isSearching 
            ? IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: AppTheme.primaryGold),
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searchController.clear();
                    _performSearch('');
                  });
                },
              )
            : Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu_rounded, color: AppTheme.primaryGold),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
          title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: AppTheme.primaryGold, fontSize: 16),
                decoration: const InputDecoration(
                  hintText: 'SEARCH LUXURY GIFTS...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 13, letterSpacing: 1.2),
                  border: InputBorder.none,
                ),
                onChanged: _performSearch,
              )
            : Row(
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
                        fontSize: 18,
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
            if (!_isSearching)
              IconButton(
                icon: const Icon(Icons.search_rounded, color: AppTheme.primaryGold),
                onPressed: () => setState(() => _isSearching = true),
              ),
            if (_isSearching && _searchController.text.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.close_rounded, color: AppTheme.primaryGold),
                onPressed: () {
                  _searchController.clear();
                  _performSearch('');
                },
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
              const HeroCarousel(),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: SectionHeader(
                  title: 'Bespoke Selection',
                  onViewAll: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProductListScreen(
                        title: 'Trending & Offers',
                        showFeaturedOnly: true,
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: SizedBox(
                  key: const ValueKey<String>('trending-list'),
                  height: 210,
                  child: _isInitialLoading 
                    ? ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        scrollDirection: Axis.horizontal,
                        itemCount: 4,
                        itemBuilder: (context, index) => const ProductSkeleton(),
                      )
                    : (_trendingProducts ?? []).isEmpty
                        ? EmptyCollectionMessage(
                            height: 210, 
                            message: _isSearching ? 'NO LUXURY MATCHES FOUND FOR "${_searchController.text}"' : 'Currently curating trending items...')
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            scrollDirection: Axis.horizontal,
                            itemCount: (_trendingProducts ?? []).length,
                            itemBuilder: (context, index) {
                              final product = _trendingProducts![index];
                              final tag = 'trending-${product.id}';
                              return ProductCard(
                                product: product,
                                heroTag: tag,
                                onFavoriteTap: () {
                                  FavoriteService().toggleFavorite(product.id);
                                  final isLiked = FavoriteService().isFavorite(product.id);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(isLiked ? '${product.name} added to favorites' : '${product.name} removed from favorites'),
                                      duration: const Duration(seconds: 1),
                                    ),
                                  );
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
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: SectionHeader(
                  title: 'Luxury Categories',
                  onViewAll: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CollectionsScreen(collections: _collections ?? []),
                    ),
                  ),
                ),
              ),
              CategorySelector(
                selectedCategoryId: _selectedCategoryId,
                collections: _collections,
                onCategorySelected: (id, title) async {
                  setState(() {
                    _selectedCategoryId = id;
                    _selectedCategoryTitle = title;
                    _isFiltering = true; // Show skeleton for grid only
                  });
                  
                  List<Product> products;
                  if (id == 'All') {
                    products = await ProductService.getAllProducts();
                  } else {
                    products = await ProductService.getCollection(collectionId: id);
                  }

                  if (mounted) {
                    setState(() {
                      _filteredProducts = products;
                      _isFiltering = false;
                    });
                  }
                },
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: SectionHeader(
                  title: _selectedCategoryId == 'All' 
                      ? 'Featured Gifts' 
                      : 'Featured $_selectedCategoryTitle',
                  onViewAll: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductListScreen(
                        title: _selectedCategoryTitle,
                        collectionId: _selectedCategoryId == 'All' ? null : _selectedCategoryId,
                      ),
                    ),
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: (_isInitialLoading || _isFiltering)
                  ? GridView.builder(
                      key: const ValueKey('loading-grid'),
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
                  : (_filteredProducts ?? []).isEmpty
                    ? EmptyCollectionMessage(
                        message: _isSearching 
                          ? 'WE COULDN\'T FIND ANY GIFTS MATCHING "${_searchController.text}"' 
                          : 'Currently curating your bespoke selection...')
                    : GridView.builder(
                        key: ValueKey<String>('featured-$_selectedCategoryId'),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: (_filteredProducts ?? []).length,
                        itemBuilder: (context, index) {
                          final product = _filteredProducts![index];
                          final tag = 'featured-${product.id}';
                          return ProductCard(
                            product: product,
                            isGrid: true,
                            heroTag: tag,
                            onFavoriteTap: () {
                              FavoriteService().toggleFavorite(product.id);
                              final isLiked = FavoriteService().isFavorite(product.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(isLiked ? '${product.name} added to favorites' : '${product.name} removed from favorites'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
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
                      ),
              ),
              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAll;
  
  const SectionHeader({super.key, required this.title, this.onViewAll});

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
          onPressed: onViewAll ?? () {},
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

class HeroCarousel extends StatefulWidget {
  const HeroCarousel({super.key});

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'The Art of Gifting',
      'subtitle': 'Exclusively curated for the discerning',
      'buttonText': 'EXPLORE NOW',
      'icon': Icons.card_giftcard,
      'gradient': [AppTheme.darkGold, AppTheme.primaryGold],
    },
    {
      'title': 'Discover Your Box',
      'subtitle': 'Take our specialized Gift Finder Quiz',
      'buttonText': 'START QUIZ',
      'icon': Icons.psychology_alt_outlined,
      'gradient': [const Color(0xFF1E1E1E), const Color(0xFF2D2D2D)],
      'isDark': true,
    },
    {
      'title': 'Elite Concierge',
      'subtitle': 'Bespoke services for your luxury needs',
      'buttonText': 'LEARN MORE',
      'icon': Icons.auto_awesome_outlined,
      'gradient': [const Color(0xFF332D15), const Color(0xFF5A4E2B)],
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _banners.length,
            itemBuilder: (context, index) {
              final banner = _banners[index];
              final isDark = banner['isDark'] ?? false;
              
              return AnimatedScale(
                scale: _currentPage == index ? 1.0 : 0.95,
                duration: const Duration(milliseconds: 300),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: banner['gradient'],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -10,
                        bottom: -10,
                        child: Icon(
                          banner['icon'],
                          size: 140,
                          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.08),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              banner['title'],
                              style: GoogleFonts.playfairDisplay(
                                color: isDark ? AppTheme.primaryGold : AppTheme.backgroundBlack,
                                fontWeight: FontWeight.w900,
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              banner['subtitle'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isDark ? Colors.white70 : AppTheme.backgroundBlack.withOpacity(0.7),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {
                                if (index == 0) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const ProductListScreen(title: 'Luxury Collection')),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? AppTheme.primaryGold : AppTheme.backgroundBlack,
                                foregroundColor: isDark ? Colors.black : AppTheme.primaryGold,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                elevation: 0,
                              ),
                              child: Text(
                                banner['buttonText'], 
                                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.5)
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentPage == index ? 16 : 6,
              height: 4,
              decoration: BoxDecoration(
                color: _currentPage == index ? AppTheme.primaryGold : Colors.grey.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CategorySelector extends StatelessWidget {
  final String selectedCategoryId;
  final List<Map<String, dynamic>>? collections;
  final Function(String id, String title) onCategorySelected;

  const CategorySelector({
    super.key,
    required this.selectedCategoryId,
    this.collections,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    // Combine "All" with fetched collections
    final List<Map<String, dynamic>> items = [
      {'id': 'All', 'title': 'All'},
      ...(collections ?? []),
    ];

    return SizedBox(
      height: 34,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final id = item['id'] as String;
          final title = item['title'] as String;
          final isSelected = id == selectedCategoryId;
          
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onCategorySelected(id, title);
            },
            child: Container(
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
                title.toUpperCase(),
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
            ),
          );
        },
      ),
    );
  }
}
