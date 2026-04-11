import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Luxury Sale!', 
      'message': 'Enjoy 20% off on all premium Gift Packs today!', 
      'time': '2h ago',
      'isRead': false,
      'type': 'sale'
    },
    {
      'title': 'Order Dispatched', 
      'message': 'Your "Midnight Velvet Box" is on its way to you.', 
      'time': '2m ago',
      'isRead': false,
      'type': 'order'
    },
    {
      'title': 'Exclusive Offer', 
      'message': 'You unlocked "Diamond Elite" status. Enjoy free shipping!', 
      'time': '1h ago',
      'isRead': false,
      'type': 'reward'
    },
    {
      'title': 'Order Confirmed', 
      'message': 'We received your order #3B-2901. Thank you for choosing 3Boxes Gifts.', 
      'time': 'Yesterday',
      'isRead': true,
      'type': 'order'
    },
    {
      'title': 'Item Restocked', 
      'message': 'An item in your saved selection is back in stock.', 
      'time': '2 days ago',
      'isRead': true,
      'type': 'favorite'
    },
    {
      'title': 'New Collection', 
      'message': 'The Summer Artisanal collection has arrived at our boutique.', 
      'time': '5 days ago',
      'isRead': true,
      'type': 'collection'
    },
  ];

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        // Mock refresh logic
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('NOTIFICATIONS UPDATED', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0, fontSize: 11)),
          backgroundColor: AppTheme.primaryGold,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _clearAll() {
    setState(() => _notifications.clear());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications cleared')),
    );
  }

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
          if (_notifications.isNotEmpty)
            TextButton(
              onPressed: _clearAll,
              child: const Text('CLEAR ALL', style: TextStyle(color: AppTheme.primaryGold, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.primaryGold,
        backgroundColor: AppTheme.backgroundBlack,
        child: _notifications.isEmpty 
          ? Stack(children: [ListView(), _buildEmptyState()]) 
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notif = _notifications[index];
                return _NotificationTile(
                  title: notif['title'],
                  message: notif['message'],
                  time: notif['time'],
                  isRead: notif['isRead'],
                  type: notif['type'],
                  onDismissed: () {
                    setState(() => _notifications.removeAt(index));
                  },
                  onTap: () {
                    setState(() => notif['isRead'] = true);
                  },
                );
              },
            ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_none_rounded, size: 80, color: AppTheme.primaryGold.withOpacity(0.1)),
          const SizedBox(height: 24),
          const Text('ALL CLEAR!', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2.0, fontSize: 18)),
          const SizedBox(height: 8),
          const Text('No new notifications at this time.', style: TextStyle(color: Colors.white24, fontSize: 13)),
        ],
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final String title;
  final String message;
  final String time;
  final bool isRead;
  final String type;
  final VoidCallback onDismissed;
  final VoidCallback onTap;

  const _NotificationTile({
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    required this.onDismissed,
    required this.onTap,
    this.isRead = false,
  });

  IconData _getIconForType(String type) {
    switch (type) {
      case 'sale': return Icons.local_offer_outlined;
      case 'order': return Icons.local_shipping_outlined;
      case 'reward': return Icons.stars_outlined;
      case 'favorite': return Icons.favorite_border_rounded;
      case 'collection': return Icons.card_giftcard_rounded;
      default: return Icons.notifications_none_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Dismissible(
      key: Key(title + time),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.redAccent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.redAccent),
      ),
      onDismissed: (direction) => onDismissed(),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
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
                  _getIconForType(type),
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
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isRead ? FontWeight.w600 : FontWeight.w900,
                              color: isDarkMode ? Colors.white : Colors.black,
                            ),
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
              if (!isRead)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(color: AppTheme.primaryGold, shape: BoxShape.circle),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
