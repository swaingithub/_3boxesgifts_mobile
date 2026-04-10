import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF0F0F0F) : AppTheme.backgroundWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? AppTheme.primaryGold : Colors.black),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Text(
          'NOTIFICATIONS',
          style: GoogleFonts.playfairDisplay(
            color: isDarkMode ? AppTheme.primaryGold : Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.done_all_rounded, size: 20, color: AppTheme.primaryGold.withOpacity(0.5)),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        children: [
          _buildSectionLabel('RECENT'),
          const SizedBox(height: 16),
          _NotificationTile(
            icon: Icons.local_shipping_outlined,
            title: 'Order Dispatched',
            message: 'Your "Midnight Velvet Box" is on its way to you.',
            time: '2m ago',
            isRead: false,
          ),
          _NotificationTile(
            icon: Icons.star_border_rounded,
            title: 'Exclusive Offer',
            message: 'You unlocked "Diamond Elite" status. Enjoy free shipping!',
            time: '1h ago',
            isRead: false,
          ),
          const SizedBox(height: 32),
          _buildSectionLabel('PREVIOUS'),
          const SizedBox(height: 16),
          _NotificationTile(
            icon: Icons.shopping_bag_outlined,
            title: 'Order Confirmed',
            message: 'We received your order #3B-2901. Thank you for choosing 3Boxes Gifts.',
            time: 'Yesterday',
            isRead: true,
          ),
          _NotificationTile(
            icon: Icons.favorite_border_rounded,
            title: 'Item Restocked',
            message: 'A item in your saved selection is back in stock.',
            time: '2 days ago',
            isRead: true,
          ),
          _NotificationTile(
            icon: Icons.card_giftcard_rounded,
            title: 'New Collection',
            message: 'The Summer Artisanal collection has arrived at our boutique.',
            time: '5 days ago',
            isRead: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w900,
        color: AppTheme.primaryGold,
        letterSpacing: 2,
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String time;
  final bool isRead;

  const _NotificationTile({
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
    this.isRead = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isRead 
              ? (isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05))
              : AppTheme.primaryGold.withOpacity(0.15),
        ),
        boxShadow: isRead ? [] : [
           BoxShadow(
             color: AppTheme.primaryGold.withOpacity(0.05),
             blurRadius: 20,
             offset: const Offset(0, 10),
           ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isRead 
                  ? (isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03))
                  : AppTheme.primaryGold.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              size: 20,
              color: isRead ? Colors.grey : AppTheme.primaryGold,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isRead ? FontWeight.w600 : FontWeight.w900,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDarkMode ? Colors.white60 : Colors.black54,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
