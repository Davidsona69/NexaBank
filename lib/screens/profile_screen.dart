// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: context.read<AuthService>().getUserData(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        final name = user?['fullName'] ?? 'User';
        final email = user?['email'] ?? 'user@example.com';
        final phone = user?['phone'] ?? '+237 6XX XXX XXX';

        return Scaffold(
          appBar: AppBar(title: const Text('Profile'), automaticallyImplyLeading: false),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 54,
                      backgroundColor: AppTheme.primary.withOpacity(0.1),
                      child: const Icon(Icons.person_rounded, size: 64, color: AppTheme.primary),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(color: AppTheme.accent, shape: BoxShape.circle),
                        child: const Icon(Icons.edit, size: 16, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                Text(email, style: const TextStyle(color: AppTheme.textMid)),
                const SizedBox(height: 40),
                
                _buildProfileItem(Icons.account_balance_wallet_outlined, 'Account Number', user?['accountNumber'] ?? 'NXB12345678'),
                _buildProfileItem(Icons.lock_outline_rounded, 'Security & PIN', 'Change your transaction PIN'),
                _buildProfileItem(Icons.palette_outlined, 'Appearance', 'Light Mode', trailing: Switch(value: false, onChanged: (_) {}, activeColor: AppTheme.accent)),
                _buildProfileItem(Icons.info_outline_rounded, 'About NexaBank', 'Version 1.0.0'),
                _buildProfileItem(Icons.headset_mic_outlined, 'Help & Support', 'Get assistance'),
                
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await context.read<AuthService>().logout();
                      if (context.mounted) {
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: AppTheme.danger),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    icon: const Icon(Icons.logout_rounded, color: AppTheme.danger, size: 20),
                    label: const Text('Sign Out', style: TextStyle(color: AppTheme.danger, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileItem(IconData icon, String title, String value, {Widget? trailing}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppTheme.primary, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textDark, fontSize: 14)),
        subtitle: Text(value, style: const TextStyle(fontSize: 12, color: AppTheme.textMid)),
        trailing: trailing ?? const Icon(Icons.chevron_right_rounded, color: Colors.grey, size: 20),
      ),
    );
  }
}
