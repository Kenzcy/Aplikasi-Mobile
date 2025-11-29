class PaymentAccount {
  String id;
  String type; // 'credit_card', 'bank_transfer', 'e_wallet'
  String name;
  String accountNumber;
  String holderName;
  String? expiryDate; // For credit cards
  String? cvv; // For credit cards
  bool isDefault;

  PaymentAccount({
    required this.id,
    required this.type,
    required this.name,
    required this.accountNumber,
    required this.holderName,
    this.expiryDate,
    this.cvv,
    this.isDefault = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'accountNumber': accountNumber,
      'holderName': holderName,
      'expiryDate': expiryDate,
      'cvv': cvv,
      'isDefault': isDefault,
    };
  }

  factory PaymentAccount.fromMap(Map<String, dynamic> map) {
    return PaymentAccount(
      id: map['id'],
      type: map['type'],
      name: map['name'],
      accountNumber: map['accountNumber'],
      holderName: map['holderName'],
      expiryDate: map['expiryDate'],
      cvv: map['cvv'],
      isDefault: map['isDefault'] ?? false,
    );
  }
}
