class OrderModel {
  final String fullName;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String email;
  final String phone;
  final String country;

  final String deliveryMethod;
  final String deliveryEstimate;
  final double deliveryCost;

  final String paymentType;
  final String cardLast4;
  final String cardExpiry;
  final String cardholderName;

  final double subtotal;

  OrderModel({
    required this.fullName,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.email,
    required this.phone,
    required this.country,
    required this.deliveryMethod,
    required this.deliveryEstimate,
    required this.deliveryCost,
    required this.paymentType,
    required this.cardLast4,
    required this.cardExpiry,
    required this.cardholderName,
    required this.subtotal,
  });

  String get fullAddress {
    return "$address\n$city, $state $zipCode";
  }

  String get paymentDisplay {
    return "$paymentType ending in $cardLast4";
  }

  double get totalAmount {
    return subtotal + deliveryCost;
  }

  String get currencySymbol {
    switch (country) {
      case 'US':
        return '\$';
      case 'TZ':
        return 'TSh';
      case 'NG':
        return '₦';
      case 'TR':
        return '₺';
      default:
        return '\$';
    }
  }
}