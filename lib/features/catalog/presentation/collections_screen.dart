import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import 'product_list_screen.dart';

class CollectionsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> collections;

  const CollectionsScreen({super.key, required this.collections});

  @override
  Widget build(BuildContext context) {
    // Filter out 'All' for the collection display
    final displayCollections = collections.where((c) => c['id'] != 'All').toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'LUXURY CATEGORIES',
          style: GoogleFonts.playfairDisplay(
            color: AppTheme.primaryGold,
            fontSize: 16,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: displayCollections.length,
        itemBuilder: (context, index) {
          final collection = displayCollections[index];
          final title = (collection['title'] as String).toUpperCase();
          final imageUrl = collection['imageUrl'] as String?;

          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductListScreen(
                  title: title,
                  collectionId: collection['id'],
                ),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.primaryGold.withOpacity(0.12),
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    if (imageUrl != null)
                      Positioned.fill(
                        child: Opacity(
                          opacity: 0.4,
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.playfairDisplay(
                                color: AppTheme.primaryGold,
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 1,
                              width: 30,
                              color: AppTheme.primaryGold.withOpacity(0.5),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'EXPLORE',
                              style: TextStyle(
                                color: Colors.white38,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
