import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import 'providers/giving_providers.dart';
import 'widgets/payment_confirmation_dialog.dart';

class GivingScreen extends ConsumerStatefulWidget {
  const GivingScreen({super.key});

  @override
  ConsumerState<GivingScreen> createState() => _GivingScreenState();
}

class _GivingScreenState extends ConsumerState<GivingScreen> {
  final _customAmountController = TextEditingController();
  final _phoneController = TextEditingController(text: '+256770001122');
  final _cardNumberController = TextEditingController();
  final _cardExpiryController = TextEditingController();
  final _cardCvcController = TextEditingController();

  @override
  void dispose() {
    _customAmountController.dispose();
    _phoneController.dispose();
    _cardNumberController.dispose();
    _cardExpiryController.dispose();
    _cardCvcController.dispose();
    super.dispose();
  }

  void _submitGiving() {
    final state = ref.read(givingProvider);
    if (state.totalAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select or enter a giving amount.')),
      );
      return;
    }

    ref.read(givingProvider.notifier).setPhoneNumber(_phoneController.text.trim());
    ref.read(givingProvider.notifier).setCardDetails(
          cardNumber: _cardNumberController.text.trim(),
          cardExpiry: _cardExpiryController.text.trim(),
          cardCvc: _cardCvcController.text.trim(),
        );

    showDialog(
      context: context,
      builder: (context) => PaymentConfirmationDialog(
        givingState: ref.read(givingProvider),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final givingState = ref.watch(givingProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final presetAmounts = [10.0, 50.0, 100.0];

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Online Giving & Tithes', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Scripture Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.zero,
                  border: Border.all(color: PMCCColors.softLavender, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: PMCCColors.deepAubergine.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      color: PMCCColors.warmGold,
                      size: 28,
                    ),
                    SizedBox(height: 10),
                    Text(
                      '2 Corinthians 9:7',
                      style: TextStyle(
                        color: PMCCColors.warmGold,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '"Every man according as he purposeth in his heart, so let him give; not grudgingly, or of necessity: for God loveth a cheerful giver."',
                      style: TextStyle(
                        color: PMCCColors.cleanWhite,
                        fontSize: 13.5,
                        fontStyle: FontStyle.italic,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // 1. Select Giving Purpose
              Text(
                '1. Select Purpose',
                style: PMCCTypography.inspirational(
                  fontSize: 16,
                  color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: GivingPurpose.values.map((p) {
                  final isSelected = givingState.purpose == p;
                  String title;
                  switch (p) {
                    case GivingPurpose.tithe:
                      title = 'Tithe';
                      break;
                    case GivingPurpose.offering:
                      title = 'Offering';
                      break;
                    case GivingPurpose.buildingFund:
                      title = 'Building Fund';
                      break;
                    case GivingPurpose.missions:
                      title = 'Missions';
                      break;
                  }
                  return ChoiceChip(
                    label: Text(title),
                    selected: isSelected,
                    selectedColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                    backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.paleLavender,
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    side: BorderSide(
                      color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                      width: 1.5,
                    ),
                    labelStyle: TextStyle(
                      color: isSelected ? PMCCColors.cleanWhite : (isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (_) {
                      ref.read(givingProvider.notifier).setPurpose(p);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 28),

              // 2. Select Amount
              Text(
                '2. Select Amount (USD)',
                style: PMCCTypography.inspirational(
                  fontSize: 16,
                  color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ...presetAmounts.map((amt) {
                    final isSelected =
                        !givingState.isCustomAmount && givingState.selectedAmount == amt;
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        child: OutlinedButton(
                          onPressed: () {
                            _customAmountController.clear();
                            ref.read(givingProvider.notifier).setPresetAmount(amt);
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: isSelected
                                ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                                : (isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite),
                            side: BorderSide(
                              color: isSelected
                                  ? (isDark ? PMCCColors.borderDarkEmphasis : PMCCColors.deepAubergine)
                                  : (isDark ? PMCCColors.borderDark : PMCCColors.borderLight),
                              width: 1.5,
                            ),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                          ),
                          child: Text(
                            '\$${amt.toInt()}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: isSelected
                                  ? PMCCColors.cleanWhite
                                  : (isDark
                                      ? PMCCColors.textDarkPrimary
                                      : PMCCColors.textPrimary),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _customAmountController,
                keyboardType: TextInputType.number,
                style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                decoration: InputDecoration(
                  labelText: 'Custom Amount (\$)',
                  prefixIcon: Icon(Icons.attach_money_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.zero,
                    borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.zero,
                    borderSide: BorderSide(color: isDark ? PMCCColors.borderDarkEmphasis : PMCCColors.royalMagenta, width: 2.0),
                  ),
                ),
                onChanged: (val) {
                  final amt = double.tryParse(val);
                  if (amt != null && amt > 0) {
                    ref.read(givingProvider.notifier).setCustomAmount(amt);
                  }
                },
              ),
              const SizedBox(height: 28),

              // 3. Payment Method
              Text(
                '3. Payment Method',
                style: PMCCTypography.inspirational(
                  fontSize: 16,
                  color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildMethodCard(
                    method: PaymentMethod.mtnMobileMoney,
                    label: 'MTN Mobile Money',
                    icon: Icons.phone_android_rounded,
                    accentColor: PMCCColors.warmGold,
                  ),
                  const SizedBox(width: 8),
                  _buildMethodCard(
                    method: PaymentMethod.airtelMoney,
                    label: 'Airtel Money',
                    icon: Icons.smartphone_rounded,
                    accentColor: PMCCColors.red,
                  ),
                  const SizedBox(width: 8),
                  _buildMethodCard(
                    method: PaymentMethod.creditCard,
                    label: 'Card',
                    icon: Icons.credit_card_rounded,
                    accentColor: PMCCColors.royalMagenta,
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // USSD Instructions & Fields
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: isDark ? PMCCColors.darkCard : PMCCColors.paleLavender,
                  borderRadius: BorderRadius.zero,
                  border: Border.all(
                    color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline_rounded,
                            size: 18, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                        const SizedBox(width: 8),
                        Text(
                          givingState.paymentMethod == PaymentMethod.creditCard
                              ? 'Credit/Debit Card Details'
                              : 'USSD Merchant Code & Phone Input',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Merchant ID: PMCC 4th Watch (PMCC01)\n'
                      'Merchant USSD: ${givingState.ussdMerchantCode}',
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (givingState.paymentMethod != PaymentMethod.creditCard)
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                        decoration: InputDecoration(
                          labelText: 'Registered Mobile Money Number',
                          prefixIcon: Icon(Icons.phone_outlined, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.zero,
                            borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                          ),
                        ),
                      )
                    else ...[
                      TextFormField(
                        controller: _cardNumberController,
                        keyboardType: TextInputType.number,
                        style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                        decoration: InputDecoration(
                          labelText: 'Card Number',
                          prefixIcon: Icon(Icons.credit_card_outlined, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.zero,
                            borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _cardExpiryController,
                              style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                              decoration: InputDecoration(
                                labelText: 'MM/YY',
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextFormField(
                              controller: _cardCvcController,
                              obscureText: true,
                              style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                              decoration: InputDecoration(
                                labelText: 'CVC',
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.zero,
                                  borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 36),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submitGiving,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                    foregroundColor: PMCCColors.cleanWhite,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                  icon: const Icon(Icons.lock_outline_rounded, size: 18, color: PMCCColors.cleanWhite),
                  label: Text(
                    'Give \$${givingState.totalAmount.toStringAsFixed(2)} Now',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite),
                  ),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMethodCard({
    required PaymentMethod method,
    required String label,
    required IconData icon,
    required Color accentColor,
  }) {
    final givingState = ref.watch(givingProvider);
    final isSelected = givingState.paymentMethod == method;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: InkWell(
        onTap: () {
          ref.read(givingProvider.notifier).setPaymentMethod(method);
        },
        borderRadius: BorderRadius.zero,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine)
                : (isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite),
            borderRadius: BorderRadius.zero,
            border: Border.all(
              color: isSelected
                  ? (isDark ? PMCCColors.borderDarkEmphasis : PMCCColors.deepAubergine)
                  : (isDark ? PMCCColors.borderDark : PMCCColors.borderLight),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? PMCCColors.warmGold : (accentColor == PMCCColors.warmGold ? (isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine) : accentColor),
                size: 24,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isSelected
                      ? PMCCColors.cleanWhite
                      : (isDark
                          ? PMCCColors.textDarkPrimary
                          : PMCCColors.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
