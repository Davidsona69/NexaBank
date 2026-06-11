// lib/screens/withdraw_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';

class WithdrawScreen extends StatelessWidget {
  const WithdrawScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Withdraw'), leading: const BackButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Enter Amount', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            const CustomTextField(hint: '50,000', label: 'Amount (XAF)', prefixIcon: Icons.payments_outlined),
            const SizedBox(height: 32),
            const Text('Select Method', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 16),
            _buildMethodTile('Orange Money', Colors.orange, true),
            const SizedBox(height: 12),
            _buildMethodTile('MTN MoMo', Colors.yellow.shade700, false),
            const SizedBox(height: 32),
            const Text('Security PIN', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            const CustomTextField(hint: '••••••', label: 'Transaction PIN', obscureText: true, prefixIcon: Icons.lock_outline),
            const SizedBox(height: 48),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: AppTheme.primary, size: 20),
                  SizedBox(width: 12),
                  Expanded(child: Text('You will be redirected to complete the withdrawal via USSD.', style: TextStyle(fontSize: 12, color: AppTheme.textMid))),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Proceed to Withdraw', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodTile(String name, Color color, bool selected) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected ? AppTheme.primary.withOpacity(0.04) : Colors.white,
        border: Border.all(color: selected ? AppTheme.primary : Colors.grey.shade200, width: selected ? 1.5 : 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: color.withOpacity(0.12), child: Icon(Icons.phone_android, color: color, size: 20)),
          const SizedBox(width: 14),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textDark)),
          const Spacer(),
          Radio(value: selected, groupValue: true, onChanged: (_) {}, activeColor: AppTheme.primary),
        ],
      ),
    );
  }
}
