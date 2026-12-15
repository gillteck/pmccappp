import 'package:flutter/material.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../providers/giving_providers.dart';

class PaymentConfirmationDialog extends StatelessWidget {
  final GivingState givingState;

  const PaymentConfirmationDialog({
    super.key,
    required this.givingState,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final txId = 'PMCC-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
        side: BorderSide(
          color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
          width: 1.5,
        ),
      ),
      backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
      title: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                  ? PMCCColors.royalMagenta.withValues(alpha: 0.3)
                  : PMCCColors.royalMagenta.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle_rounded,
              color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
              size: 40,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Giving Instruction & Receipt',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? PMCCColors.darkBackground : PMCCColors.paleLavender,
                borderRadius: BorderRadius.zero,
                border: Border.all(
                  color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'TOTAL GIVING AMOUNT',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${givingState.totalAmount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: isDark ? PMCCColors.cleanWhite : PMCCColors.deepAubergine,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildDetailRow('Transaction Ref:', txId, isDark),
            _buildDetailRow('Purpose:', givingState.purposeName, isDark),
            _buildDetailRow('Payment Method:', givingState.paymentMethodName, isDark),
            if (givingState.paymentMethod != PaymentMethod.creditCard)
              _buildDetailRow('Mobile Number:', givingState.phoneNumber.isEmpty ? '+256770001122' : givingState.phoneNumber, isDark),
            _buildDetailRow('Merchant ID:', 'PMCC 4th Watch (Code: PMCC01)', isDark),
            const Divider(height: 24, thickness: 1.5),
            Text(
              'USSD Payment Steps:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              givingState.paymentMethod == PaymentMethod.mtnMobileMoney
                  ? '1. Dial *165# on your phone.\n2. Select Option 4 (Payments).\n3. Enter Merchant Code: PMCC01.\n4. Enter Amount \$${givingState.totalAmount.toStringAsFixed(0)} (UGX equivalent).\n5. Enter your PIN to approve.'
                  : givingState.paymentMethod == PaymentMethod.airtelMoney
                      ? '1. Dial *185# on your phone.\n2. Select Pay Merchant.\n3. Enter Merchant Code: PMCC01.\n4. Enter Amount \$${givingState.totalAmount.toStringAsFixed(0)} (UGX equivalent).\n5. Enter your PIN to approve.'
                      : 'Card payment authorization sent to issuer. You will receive an SMS payment notification shortly.',
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
              ),
            ),
          ],
        ),
      ),
      actions: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
              foregroundColor: PMCCColors.cleanWhite,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: const Text('Done & Thank You', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
