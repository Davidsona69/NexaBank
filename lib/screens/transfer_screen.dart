// lib/screens/transfer_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transfer'), leading: const BackButton()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recipient Details', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            const CustomTextField(hint: '673 123 456', label: 'Recipient Account / Phone', prefixIcon: Icons.person_outline),
            const SizedBox(height: 24),
            const Text('Transfer Amount', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            const CustomTextField(hint: '25,000', label: 'Amount (XAF)', prefixIcon: Icons.payments_outlined),
            const SizedBox(height: 24),
            const Text('Security', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            const CustomTextField(hint: '••••••', label: 'Transaction PIN', obscureText: true, prefixIcon: Icons.lock_outline),
            const SizedBox(height: 24),
            const Text('Note (Optional)', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textDark)),
            const SizedBox(height: 12),
            const CustomTextField(hint: 'Payment for lunch', label: 'Reference / Note', prefixIcon: Icons.notes),
            const SizedBox(height: 48),
            PrimaryButton(label: 'Transfer Now', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}
