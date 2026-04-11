import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../catalog/data/mock_data.dart';
import 'package:cached_network_image/cached_network_image.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _allOrders = [
    {'id': '#7384', 'status': 'Delivered', 'item': MockData.products[0], 'date': 'March 14, 2024', 'price': MockData.products[0].price},
    {'id': '#7122', 'status': 'Processing', 'item': MockData.products[1], 'date': 'March 28, 2024', 'price': MockData.products[1].price},
    {'id': '#6981', 'status': 'Shipped', 'item': MockData.products[2], 'date': 'April 02, 2024', 'price': MockData.products[2].price},
    {'id': '#7520', 'status': 'Processing', 'item': MockData.products[3], 'date': 'April 03, 2024', 'price': MockData.products[3].price},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getFilteredOrders(String status) {
    if (status == 'All') return _allOrders;
    if (status == 'Ongoing') {
      return _allOrders.where((o) => o['status'] == 'Processing' || o['status'] == 'Shipped').toList();
    }
    return _allOrders.where((o) => o['status'] == 'Delivered').toList();
  }

  Future<void> _handleRefresh() async {
    // Simulate luxury network delay
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        // In a real app, you would fetch fresh orders here
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('ORDER HISTORY UPDATED', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0, fontSize: 11)),
          backgroundColor: AppTheme.primaryGold,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 100),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  void _showOrderDetail(Map<String, dynamic> order) {
    final item = order['item'] as dynamic;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Text(
                  'ORDER ${order['id']}', 
                  style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2.0, fontSize: 18),
                ),
                const Spacer(),
                _buildStatusBadge(order['status']),
              ],
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CachedNetworkImage(imageUrl: item.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('\$${order['price']}', style: const TextStyle(color: AppTheme.primaryGold, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text('SHIPPING INFO', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primaryGold, letterSpacing: 1.0)),
            const SizedBox(height: 12),
            const Text('Alexander Thorne', style: TextStyle(fontWeight: FontWeight.w600)),
            const Text('123 Elite Avenue, New York, NY', style: TextStyle(color: Colors.white54, fontSize: 13)),
            const SizedBox(height: 32),
            const Text('PAYMENT INFO', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.primaryGold, letterSpacing: 1.0)),
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(Icons.credit_card, size: 16, color: Colors.white70),
                SizedBox(width: 8),
                Text('**** **** **** 4242', style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryGold, foregroundColor: Colors.black),
                child: const Text('CLOSE', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MY ORDERS', style: TextStyle(letterSpacing: 2.0, fontSize: 18)),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppTheme.primaryGold,
              ),
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.0),
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: 'ALL'),
                Tab(text: 'ONGOING'),
                Tab(text: 'HISTORY'),
              ],
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.primaryGold,
        backgroundColor: AppTheme.backgroundBlack,
        displacement: 20,
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildOrderList('All'),
            _buildOrderList('Ongoing'),
            _buildOrderList('History'),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderList(String filter) {
    final filteredOrders = _getFilteredOrders(filter);

    if (filteredOrders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined, size: 60, color: Colors.white10),
            const SizedBox(height: 16),
            const Text('No orders found', style: TextStyle(color: Colors.white24)),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      padding: const EdgeInsets.all(24),
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        final item = order['item'] as dynamic;
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;

        return GestureDetector(
          onTap: () => _showOrderDetail(order),
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
              ),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(imageUrl: item.imageUrl, width: 70, height: 70, fit: BoxFit.cover),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(order['id'], style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryGold)),
                          Text(order['date'], style: TextStyle(fontSize: 10, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4))),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14), overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 8),
                      _buildStatusBadge(order['status']),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color = Colors.blueAccent;
    if (status == 'Delivered') color = Colors.greenAccent;
    if (status == 'Processing') color = Colors.orangeAccent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(), 
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }
}
