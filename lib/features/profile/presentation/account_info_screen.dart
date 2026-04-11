import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../data/profile_service.dart';
import '../../auth/data/auth_service.dart';

class AccountInfoScreen extends StatefulWidget {
  const AccountInfoScreen({super.key});

  @override
  State<AccountInfoScreen> createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfile() async {
    final token = await AuthService.getToken();
    if (token != null) {
      final profile = await ProfileService.getProfile(token);
      if (profile != null && mounted) {
        final address = profile['defaultAddress'];
        String formattedAddress = '';
        if (address != null) {
          formattedAddress = '${address['address1'] ?? ''}, ${address['city'] ?? ''}, ${address['province'] ?? ''}'.trim();
          if (formattedAddress.endsWith(',')) formattedAddress = formattedAddress.substring(0, formattedAddress.length - 1);
        }

        setState(() {
          _nameController.text = '${profile['firstName'] ?? ''} ${profile['lastName'] ?? ''}'.trim();
          _emailController.text = profile['email'] ?? '';
          _phoneController.text = profile['phone'] ?? '';
          _addressController.text = formattedAddress;
          _isLoading = false;
        });
        return;
      }
    }
    if (mounted) setState(() => _isLoading = false);
  }

  void _saveProfile() async {
    setState(() => _isSaving = true);
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully (Simulation)')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('ACCOUNT INFO', style: TextStyle(letterSpacing: 2.0, fontSize: 18)),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator(color: AppTheme.primaryGold)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('ACCOUNT INFO', style: TextStyle(letterSpacing: 2.0, fontSize: 18)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _buildEditableField('Full Name', _nameController, Icons.person_outline),
            _buildEditableField('Email Address', _emailController, Icons.email_outlined),
            _buildEditableField('Phone Number', _phoneController, Icons.phone_outlined),
            _buildEditableField('Shipping Address', _addressController, Icons.location_on_outlined, maxLines: 2),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGold,
                  foregroundColor: Colors.black,
                  disabledBackgroundColor: AppTheme.primaryGold.withOpacity(0.5),
                ),
                child: _isSaving 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.black)))
                  : const Text('UPDATE PROFILE', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditableField(String label, TextEditingController controller, IconData icon, {int maxLines = 1}) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(14, 11, 14, 7),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDarkMode ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.04),
        ),
      ),
      child: Row(
        crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppTheme.primaryGold.withOpacity(0.05),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: AppTheme.primaryGold, size: 19),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.primaryGold, 
                    fontSize: 9, 
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.9,
                  ),
                ),
                TextField(
                  controller: controller,
                  maxLines: maxLines,
                  style: TextStyle(
                    color: onSurface, 
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 3),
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
