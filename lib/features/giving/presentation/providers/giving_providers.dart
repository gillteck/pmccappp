import 'package:flutter_riverpod/flutter_riverpod.dart';

enum GivingPurpose { tithe, offering, buildingFund, missions }

enum PaymentMethod { mtnMobileMoney, airtelMoney, creditCard }

class GivingState {
  final GivingPurpose purpose;
  final double selectedAmount;
  final bool isCustomAmount;
  final double customAmount;
  final PaymentMethod paymentMethod;
  final String phoneNumber;
  final String cardNumber;
  final String cardExpiry;
  final String cardCvc;

  const GivingState({
    this.purpose = GivingPurpose.tithe,
    this.selectedAmount = 50.0,
    this.isCustomAmount = false,
    this.customAmount = 0.0,
    this.paymentMethod = PaymentMethod.mtnMobileMoney,
    this.phoneNumber = '',
    this.cardNumber = '',
    this.cardExpiry = '',
    this.cardCvc = '',
  });

  double get totalAmount => isCustomAmount ? customAmount : selectedAmount;

  String get purposeName {
    switch (purpose) {
      case GivingPurpose.tithe:
        return 'Tithe & First Fruits';
      case GivingPurpose.offering:
        return 'Love Offering';
      case GivingPurpose.buildingFund:
        return 'Building & Cathedral Fund';
      case GivingPurpose.missions:
        return 'Global Evangelism & Missions';
    }
  }

  String get paymentMethodName {
    switch (paymentMethod) {
      case PaymentMethod.mtnMobileMoney:
        return 'MTN Mobile Money';
      case PaymentMethod.airtelMoney:
        return 'Airtel Money';
      case PaymentMethod.creditCard:
        return 'Credit / Debit Card';
    }
  }

  String get ussdMerchantCode {
    switch (paymentMethod) {
      case PaymentMethod.mtnMobileMoney:
        return '*165# -> Pay Merchant (PMCC01)';
      case PaymentMethod.airtelMoney:
        return '*185# -> Pay Merchant (PMCC01)';
      case PaymentMethod.creditCard:
        return 'Online Card Payment Gateway';
    }
  }

  GivingState copyWith({
    GivingPurpose? purpose,
    double? selectedAmount,
    bool? isCustomAmount,
    double? customAmount,
    PaymentMethod? paymentMethod,
    String? phoneNumber,
    String? cardNumber,
    String? cardExpiry,
    String? cardCvc,
  }) {
    return GivingState(
      purpose: purpose ?? this.purpose,
      selectedAmount: selectedAmount ?? this.selectedAmount,
      isCustomAmount: isCustomAmount ?? this.isCustomAmount,
      customAmount: customAmount ?? this.customAmount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      cardNumber: cardNumber ?? this.cardNumber,
      cardExpiry: cardExpiry ?? this.cardExpiry,
      cardCvc: cardCvc ?? this.cardCvc,
    );
  }
}

class GivingNotifier extends StateNotifier<GivingState> {
  GivingNotifier() : super(const GivingState());

  void setPurpose(GivingPurpose purpose) {
    state = state.copyWith(purpose: purpose);
  }

  void setPresetAmount(double amount) {
    state = state.copyWith(
      selectedAmount: amount,
      isCustomAmount: false,
    );
  }

  void setCustomAmount(double amount) {
    state = state.copyWith(
      customAmount: amount,
      isCustomAmount: true,
    );
  }

  void setPaymentMethod(PaymentMethod method) {
    state = state.copyWith(paymentMethod: method);
  }

  void setPhoneNumber(String phone) {
    state = state.copyWith(phoneNumber: phone);
  }

  void setCardDetails({
    required String cardNumber,
    required String cardExpiry,
    required String cardCvc,
  }) {
    state = state.copyWith(
      cardNumber: cardNumber,
      cardExpiry: cardExpiry,
      cardCvc: cardCvc,
    );
  }
}

final givingProvider =
    StateNotifierProvider<GivingNotifier, GivingState>((ref) {
  return GivingNotifier();
});
