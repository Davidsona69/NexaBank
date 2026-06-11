// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../theme.dart';
import 'deposit_screen.dart';
import 'withdraw_screen.dart';
import 'transfer_screen.dart';
import 'transactions_screen.dart';
import 'quiz_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardView(),
    const TransactionsScreen(),
    const QuizScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: AppTheme.textMid,
        backgroundColor: Colors.white,
        elevation: 20,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long_rounded), label: 'Transactions'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz_outlined), activeIcon: Icon(Icons.quiz_rounded), label: 'Quiz'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>?>(
      future: context.read<AuthService>().getUserData(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        final name = user?['fullName'] ?? 'User';
        final balance = (user?['balance'] ?? 250000.0).toDouble();

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Good day, 👋', style: TextStyle(color: AppTheme.textMid, fontSize: 13)),
                        Text(name, style: Theme.of(context).textTheme.headlineMedium),
                      ],
                    ),
                    const Icon(Icons.notifications_outlined, size: 28, color: AppTheme.textDark),
                  ],
                ),
                const SizedBox(height: 24),
                
                // ── Balance Card ─────────────────────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primary, Color(0xFF1A3A60)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primary.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Balance', style: TextStyle(color: Colors.white60, fontSize: 13)),
                          const Icon(Icons.visibility_outlined, color: Colors.white60, size: 20),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('XAF ${_formatBalance(balance)}', 
                        style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 20),
                      Container(height: 1, color: Colors.white.withOpacity(0.1)),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Available Balance', style: TextStyle(color: Colors.white60, fontSize: 12)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: AppTheme.accent.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                            child: const Text('ACTIVE', style: TextStyle(color: AppTheme.accent, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                
                // ── Action Buttons ───────────────────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildActionButton(context, Icons.add_circle_outline, 'Deposit', const DepositScreen()),
                    _buildActionButton(context, Icons.remove_circle_outline, 'Withdraw', const WithdrawScreen()),
                    _buildActionButton(context, Icons.send_outlined, 'Transfer', const TransferScreen()),
                    _buildActionButton(context, Icons.grid_view_outlined, 'More', null),
                  ],
                ),
                const SizedBox(height: 32),
                
                const Text('Quick Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildServiceItem('Orange Money', Icons.phone_android, Colors.orange),
                    _buildServiceItem('MTN MoMo', Icons.phone_android, Colors.yellow.shade700),
                    _buildServiceItem('Utilities', Icons.lightbulb_outline, AppTheme.accentAlt),
                    _buildServiceItem('Bill Pay', Icons.receipt_outlined, AppTheme.success),
                  ],
                ),
                const SizedBox(height: 32),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Recent Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
                    TextButton(onPressed: () {}, child: const Text('See All', style: TextStyle(color: AppTheme.accentAlt))),
                  ],
                ),
                _buildRecentTransaction('Deposit', 'Today, 10:30 AM', '+ XAF 100,000', AppTheme.success),
                _buildRecentTransaction('Withdraw', 'Today, 09:15 AM', '- XAF 20,000', AppTheme.danger),
                _buildRecentTransaction('Transfer to John', 'Yesterday', '- XAF 30,000', AppTheme.danger),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatBalance(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
  }

  Widget _buildActionButton(BuildContext context, IconData icon, String label, Widget? target) {
    return GestureDetector(
      onTap: target != null ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => target)) : null,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: AppTheme.primary, size: 26),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
        ],
      ),
    );
  }

  Widget _buildServiceItem(String label, IconData icon, Color color) {
    return Column(
      children: [
        CircleAvatar(backgroundColor: color.withOpacity(0.12), radius: 24, child: Icon(icon, color: color, size: 22)),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppTheme.textMid)),
      ],
    );
  }

  Widget _buildRecentTransaction(String title, String time, String amount, Color amountColor) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.swap_horiz_rounded, color: AppTheme.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.textDark)),
      subtitle: Text(time, style: const TextStyle(fontSize: 12, color: AppTheme.textMid)),
      trailing: Text(amount, style: TextStyle(color: amountColor, fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }
}
