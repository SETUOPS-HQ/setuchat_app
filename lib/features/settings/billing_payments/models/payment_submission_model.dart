enum PaymentStatus {
  pendingVerification('PENDING VERIFICATION'),
  verified('VERIFIED'),
  failed('FAILED');

  final String label;
  const PaymentStatus(this.label);
}

class PaymentSubmissionModel {
  final String id;
  final String date;
  final String planAndCycle;
  final String method; // BKASH, NAGAD, CARD, etc.
  final String transactionId;
  final int amount;
  final String currency;
  final PaymentStatus status;

  const PaymentSubmissionModel({
    required this.id,
    required this.date,
    required this.planAndCycle,
    required this.method,
    required this.transactionId,
    required this.amount,
    this.currency = 'BDT',
    this.status = PaymentStatus.pendingVerification,
  });

  PaymentSubmissionModel copyWith({
    String? id,
    String? date,
    String? planAndCycle,
    String? method,
    String? transactionId,
    int? amount,
    String? currency,
    PaymentStatus? status,
  }) {
    return PaymentSubmissionModel(
      id: id ?? this.id,
      date: date ?? this.date,
      planAndCycle: planAndCycle ?? this.planAndCycle,
      method: method ?? this.method,
      transactionId: transactionId ?? this.transactionId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      status: status ?? this.status,
    );
  }
}
