// lib/screens/transactions_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions'), automaticallyImplyLeading: false),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search transactions',
                prefixIcon: const Icon(Icons.search, color: AppTheme.textMid),
                filled: true,
                fillColor: AppTheme.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All', true),
                  _buildFilterChip('Deposit', false),
                  _buildFilterChip('Withdraw', false),
                  _buildFilterChip('Transfer', false),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildTransactionItem('Deposit', 'Today, 10:30 AM', '+ XAF 100,000', Icons.arrow_downward_rounded, AppTheme.success),
                _buildTransactionItem('Withdraw', 'Today, 09:15 AM', '- XAF 20,000', Icons.arrow_upward_rounded, AppTheme.danger),
                _buildTransactionItem('Transfer to John', 'Yesterday, 04:30 PM', '- XAF 30,000', Icons.swap_horiz_rounded, AppTheme.danger),
                _buildTransactionItem('Withdraw', '12 May 2024, 11:20 AM', '- XAF 20,000', Icons.arrow_upward_rounded, AppTheme.danger),
                _buildTransactionItem('Deposit', '10 May 2024, 02:45 PM', '+ XAF 50,000', Icons.arrow_downward_rounded, AppTheme.success),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AppTheme.primary : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? AppTheme.primary : Colors.grey.shade200),
      ),
      child: Text(label, style: TextStyle(color: selected ? Colors.white : AppTheme.textMid, fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }

  Widget _buildTransactionItem(String title, String subtitle, String amount, IconData icon, Color amountColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: AppTheme.surface, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: AppTheme.primary, size: 22),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textMid)),
        trailing: Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: amountColor, fontSize: 14)),
      ),
    );
  }
}
