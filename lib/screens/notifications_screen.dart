import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Luxury Sale!', 
      'message': 'Enjoy 20% off on all premium Gift Packs today!', 
      'time': '2h ago',
      'isRead': false,
      'type': 'sale'
    },
    {
      'title': 'Order Shipped', 
      'message': 'Your order #7384 has been successfully delivered.', 
      'time': '1d ago',
      'isRead': true,
      'type': 'order'
    },
    {
      'title': 'Elite Reward', 
      'message': 'You have earned 500 loyalty points for your last purchase.', 
      'time': '5d ago',
      'isRead': false,
      'type': 'reward'
    },
  ];

  void _clearAll() {
    setState(() => _notifications.clear());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications cleared')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NOTIFICATIONS', style: TextStyle(letterSpacing: 2.0, fontSize: 18)),
        centerTitle: true,
        actions: [
          if (_notifications.isNotEmpty)
            TextButton(
              onPressed: _clearAll,
              child: const Text('CLEAR ALL', style: TextStyle(color: AppTheme.primaryGold, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
        ],
      ),
      body: _notifications.isEmpty ? _buildEmptyState() : ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notif = _notifications[index];
          final isDarkMode = Theme.of(context).brightness == Brightness.dark;

          return Dismissible(
            key: Key(notif['title'] + index.toString()),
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
            onDismissed: (_) {
              setState(() => _notifications.removeAt(index));
            },
            child: GestureDetector(
              onTap: () {
                setState(() => notif['isRead'] = true);
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGold.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _getIconForType(notif['type']), 
                        color: AppTheme.primaryGold, 
                        size: 20,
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
                                  notif['title'].toString(), 
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold, 
                                    fontSize: 16,
                                    color: notif['isRead'] ? Theme.of(context).colorScheme.onSurface.withOpacity(0.4) : Theme.of(context).colorScheme.onSurface,
                                  ),
                                ),
                              ),
                              if (!notif['isRead'])
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(color: AppTheme.primaryGold, shape: BoxShape.circle),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            notif['time'].toString(), 
                            style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4)),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            notif['message'].toString(), 
                            style: TextStyle(
                              fontSize: 13, 
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(notif['isRead'] ? 0.3 : 0.6),
                              height: 1.4,
                            ),
                          ),
                        ],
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

  IconData _getIconForType(String type) {
    switch (type) {
      case 'sale': return Icons.local_offer_outlined;
      case 'order': return Icons.local_shipping_outlined;
      case 'reward': return Icons.stars_outlined;
      default: return Icons.notifications_none_rounded;
    }
  }
}
