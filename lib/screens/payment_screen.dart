import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../models/order_model.dart';
import 'order_confirmation_screen.dart';

class PaymentScreen extends StatefulWidget {
  final OrderModel orderData;

  const PaymentScreen({super.key, required this.orderData});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late String _selectedPaymentMethod = 'credit_card';
  late String _cardholderName = '';
  late String _cardNumber = '';
  late String _expiryDate = '';
  late String _postalCode = '';

  late String _fullName = '';
  late String _email = '';
  late String _phone = '';
  late String _address = '';
  late String _city = '';
  late String _state = '';
  late String _zipCode = '';
  late String _country = 'TR';

  final Map<String, Map<String, dynamic>> _countryData = {
    'US': {
      'name': 'United States',
      'states': {
        'California': ['Los Angeles', 'San Francisco', 'San Diego', 'Sacramento'],
        'New York': ['New York City', 'Buffalo', 'Albany', 'Rochester'],
        'Texas': ['Houston', 'Dallas', 'Austin', 'San Antonio'],
        'Florida': ['Miami', 'Orlando', 'Tampa', 'Jacksonville'],
      },
      'zipFormat': '5 digits (e.g., 90210)',
    },
    'TZ': {
      'name': 'Tanzania',
      'states': {
        'Dar es Salaam': ['Dar es Salaam', 'Kinondoni', 'Ilala', 'Temeke'],
        'Arusha': ['Arusha', 'Moshi', 'Karatu'],
        'Dodoma': ['Dodoma', 'Kondoa', 'Mpwapwa'],
        'Mwanza': ['Mwanza', 'Sengerema', 'Geita'],
      },
      'zipFormat': '5 digits',
    },
    'NG': {
      'name': 'Nigeria',
      'states': {
        'Lagos': ['Lagos', 'Ikeja', 'Victoria Island', 'Lekki'],
        'Abuja': ['Abuja', 'Garki', 'Wuse', 'Maitama'],
        'Kano': ['Kano', 'Fagge', 'Nassarawa'],
        'Rivers': ['Port Harcourt', 'Obio-Akpor', 'Eleme'],
      },
      'zipFormat': '6 digits',
    },
    'TR': {
      'name': 'Turkey',
      'states': {
        'Istanbul': ['Istanbul', 'Kadikoy', 'Besiktas', 'Uskudar'],
        'Ankara': ['Ankara', 'Cankaya', 'Kecioren', 'Mamak'],
        'Izmir': ['Izmir', 'Bornova', 'Karsiyaka', 'Konak'],
        'Antalya': ['Antalya', 'Alanya', 'Manavgat', 'Kemer'],
      },
      'zipFormat': '5 digits',
    },
  };

  List<String> get _availableStates {
    final countryInfo = _countryData[_country];
    if (countryInfo == null) return [];
    return (countryInfo['states'] as Map<String, List<String>>).keys.toList();
  }

  List<String> get _availableCities {
    final countryInfo = _countryData[_country];
    if (countryInfo == null) return [];
    final states = countryInfo['states'] as Map<String, List<String>>;
    if (_state.isEmpty || !states.containsKey(_state)) return [];
    return states[_state] ?? [];
  }

  @override
  void initState() {
    super.initState();
    _fullName = widget.orderData.fullName;
    _email = widget.orderData.email;
    _phone = widget.orderData.phone;
    _address = widget.orderData.address;
    _country = widget.orderData.country.isNotEmpty ? widget.orderData.country : 'TR';
    
    final countryInfo = _countryData[_country];
    if (countryInfo != null) {
      final states = (countryInfo['states'] as Map<String, List<String>>).keys.toList();
      _state = states.contains(widget.orderData.state) ? widget.orderData.state : (states.isNotEmpty ? states.first : '');
      
      final cities = (countryInfo['states'] as Map<String, List<String>>)[_state] ?? [];
      _city = cities.contains(widget.orderData.city) ? widget.orderData.city : (cities.isNotEmpty ? cities.first : '');
    } else {
      _state = '';
      _city = '';
    }
    
    _zipCode = widget.orderData.zipCode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment"),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                "Shipping Address",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildAddressForm(),
              const SizedBox(height: 24),
              _buildPaymentMethodSelection(),
              const SizedBox(height: 20),
              if (_selectedPaymentMethod == 'credit_card') _buildCardForm(),
              if (_selectedPaymentMethod == 'bank_transfer') _buildBankTransferForm(),
              const SizedBox(height: 24),
              _buildPaymentAmount(),
              const SizedBox(height: 24),
              _buildConfirmButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddressForm() {
    return Column(
      children: [
        TextFormField(
          initialValue: _fullName,
          onSaved: (value) => _fullName = value ?? '',
          decoration: const InputDecoration(
            labelText: "Full Name *",
            hintText: "Enter full name",
            border: OutlineInputBorder(),
          ),
          validator: (value) =>
              value == null || value.isEmpty ? "Full name required" : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          initialValue: _email,
          onSaved: (value) => _email = value ?? '',
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: "Email Address *",
            hintText: "Enter email address",
            border: OutlineInputBorder(),
          ),
          validator: (value) => value == null || !value.contains('@')
              ? "Enter valid email"
              : null,
        ),
        const SizedBox(height: 16),
        IntlPhoneField(
          onSaved: (phone) => _phone = phone?.completeNumber ?? '',
          initialCountryCode: 'TR',
          initialValue: _phone,
          decoration: const InputDecoration(
            labelText: "Phone Number *",
            border: OutlineInputBorder(),
          ),
          onChanged: (phone) {
            _phone = phone.completeNumber;
          },
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _country,
          decoration: const InputDecoration(
            labelText: "Country *",
            border: OutlineInputBorder(),
          ),
          items: _countryData.entries.map((entry) {
            return DropdownMenuItem(
              value: entry.key,
              child: Text(entry.value['name'] as String),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _country = value;
                final states = _availableStates;
                _state = states.isNotEmpty ? states.first : '';
                final cities = _availableCities;
                _city = cities.isNotEmpty ? cities.first : '';
              });
            }
          },
          onSaved: (value) => _country = value ?? 'TR',
          validator: (value) => value == null ? "Country required" : null,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                initialValue: _state.isNotEmpty && _availableStates.contains(_state) ? _state : null,
                decoration: const InputDecoration(
                  labelText: "State",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                ),
                items: _availableStates.map((state) {
                  return DropdownMenuItem(
                    value: state,
                    child: Text(state, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _state = value;
                      final cities = _availableCities;
                      _city = cities.isNotEmpty ? cities.first : '';
                    });
                  }
                },
                onSaved: (value) => _state = value ?? '',
                validator: (value) => value == null || value.isEmpty ? "Required" : null,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                initialValue: _city.isNotEmpty && _availableCities.contains(_city) ? _city : null,
                decoration: const InputDecoration(
                  labelText: "City",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                ),
                items: _availableCities.map((city) {
                  return DropdownMenuItem(
                    value: city,
                    child: Text(city, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _city = value;
                    });
                  }
                },
                onSaved: (value) => _city = value ?? '',
                validator: (value) => value == null || value.isEmpty ? "Required" : null,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: TextFormField(
                initialValue: _zipCode,
                onSaved: (value) => _zipCode = value ?? '',
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "ZIP",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                ),
                validator: (value) => value == null || value.isEmpty ? "Required" : null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _selectedPaymentMethod = 'bank_transfer';
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Text(
                  "Bank Transfer",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: _selectedPaymentMethod == 'bank_transfer'
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _selectedPaymentMethod == 'bank_transfer'
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_right,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
        
        InkWell(
          onTap: () {
            setState(() {
              _selectedPaymentMethod = 'credit_card';
            });
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Text(
                  "Credit/Debit Card",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: _selectedPaymentMethod == 'credit_card'
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _selectedPaymentMethod == 'credit_card'
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_right,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
        
        if (_selectedPaymentMethod == 'credit_card')
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: Row(
              children: [
                _buildCardLogo('mastercard'),
                const SizedBox(width: 12),
                _buildCardLogo('visa'),
                const SizedBox(width: 12),
                _buildCardLogo('verve'),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildCardLogo(String cardType) {
    Widget logoWidget;
    
    switch (cardType) {
      case 'mastercard':
        logoWidget = Container(
          width: 50,
          height: 35,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: 10,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEB001B),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                left: 22,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF79E1B).withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        );
        break;
      case 'visa':
        logoWidget = Container(
          width: 50,
          height: 35,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Center(
            child: Text(
              'VISA',
              style: TextStyle(
                color: Color(0xFF1A1F71),
                fontSize: 14,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        );
        break;
      case 'verve':
        logoWidget = Container(
          width: 50,
          height: 35,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Center(
            child: Text(
              'Verve',
              style: TextStyle(
                color: Colors.red[700],
                fontSize: 12,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        );
        break;
      default:
        logoWidget = const SizedBox();
    }
    
    return logoWidget;
  }

  Widget _buildBankTransferForm() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Bank Transfer Details",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.account_balance, color: Colors.blue[700]),
                      const SizedBox(width: 8),
                      const Text(
                        "Transfer to this account",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildBankDetailRow("Bank Name", "First National Bank"),
                  _buildBankDetailRow("Account Name", "Simaclaverly LLC"),
                  _buildBankDetailRow("Account Number", "1234567890"),
                  _buildBankDetailRow("Routing Number", "021000021"),
                  _buildBankDetailRow("SWIFT Code", "FNBAUS33"),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Amount to Transfer",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      Text(
                        "${widget.orderData.currencySymbol}${widget.orderData.totalAmount.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.orange[700], size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Please use your email as the transfer reference for faster verification.",
                      style: TextStyle(fontSize: 13, color: Colors.orange[900]),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: "Transfer Reference / Transaction ID *",
                hintText: "Enter your bank transfer reference",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.receipt_long),
              ),
              validator: (value) =>
                  _selectedPaymentMethod == 'bank_transfer' && (value == null || value.isEmpty)
                      ? "Please enter transfer reference"
                      : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Sender Bank *",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.account_balance_wallet),
              ),
              items: const [
                DropdownMenuItem(value: "chase", child: Text("Chase Bank")),
                DropdownMenuItem(value: "bofa", child: Text("Bank of America")),
                DropdownMenuItem(value: "wells", child: Text("Wells Fargo")),
                DropdownMenuItem(value: "citi", child: Text("Citibank")),
                DropdownMenuItem(value: "other", child: Text("Other Bank")),
              ],
              onChanged: (value) {},
              validator: (value) =>
                  _selectedPaymentMethod == 'bank_transfer' && value == null
                      ? "Please select your bank"
                      : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBankDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Row(
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
              const SizedBox(width: 8),
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$label copied to clipboard')),
                  );
                },
                child: Icon(Icons.copy, size: 16, color: Colors.blue[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          decoration: const InputDecoration(
            labelText: "Name on Card *",
            hintText: "e.g. John Smith",
            border: OutlineInputBorder(),
            isDense: true,
          ),
          textCapitalization: TextCapitalization.words,
          onSaved: (value) => _cardholderName = value ?? '',
          validator: (value) {
            if (value == null || value.isEmpty) return "Required";
            final names = value.trim().split(RegExp(r'\s+'));
            if (names.length < 2) return "Enter first and last name";
            if (names.any((n) => n.length < 2)) return "Each name must be at least 2 characters";
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Card Number *",
            hintText: "1234 5678 9012 3456",
            border: OutlineInputBorder(),
            isDense: true,
          ),
          maxLength: 19,
          onChanged: (value) {
            final digits = value.replaceAll(RegExp(r'\D'), '');
            final buffer = StringBuffer();
            for (int i = 0; i < digits.length; i++) {
              if (i > 0 && i % 4 == 0) buffer.write(' ');
              buffer.write(digits[i]);
            }
            final formatted = buffer.toString();
            if (formatted != value) {
            }
          },
          onSaved: (value) => _cardNumber = value?.replaceAll(' ', '') ?? '',
          validator: (value) {
            if (value == null || value.isEmpty) return "Required";
            final digits = value.replaceAll(RegExp(r'\D'), '');
            if (digits.length < 13 || digits.length > 19) {
              return "Card number must be 13-19 digits";
            }
            int sum = 0;
            bool alternate = false;
            for (int i = digits.length - 1; i >= 0; i--) {
              int digit = int.parse(digits[i]);
              if (alternate) {
                digit *= 2;
                if (digit > 9) digit -= 9;
              }
              sum += digit;
              alternate = !alternate;
            }
            if (sum % 10 != 0) return "Invalid card number";
            return null;
          },
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                decoration: const InputDecoration(
                  labelText: "MM/YY *",
                  hintText: "12/28",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                ),
                maxLength: 5,
                keyboardType: TextInputType.number,
                onSaved: (value) => _expiryDate = value ?? '',
                validator: (value) {
                  if (value == null || value.isEmpty) return "Required";
                  final regex = RegExp(r'^(0[1-9]|1[0-2])/([0-9]{2})$');
                  if (!regex.hasMatch(value)) return "Use MM/YY";
                  final parts = value.split('/');
                  final month = int.parse(parts[0]);
                  final year = int.parse('20${parts[1]}');
                  final now = DateTime.now();
                  final expiry = DateTime(year, month + 1, 0);
                  if (expiry.isBefore(now)) return "Card expired";
                  return null;
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.number,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "CVV *",
                  hintText: "123",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                ),
                maxLength: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) return "Required";
                  if (!RegExp(r'^[0-9]{3,4}$').hasMatch(value)) {
                    return "3-4 digits";
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextFormField(
          decoration: const InputDecoration(
            labelText: "Postal Code *",
            border: OutlineInputBorder(),
            isDense: true,
          ),
          onSaved: (value) => _postalCode = value ?? '',
          validator: (value) =>
              value == null || value.isEmpty ? "Required" : null,
        ),
      ],
    );
  }

  Widget _buildPaymentAmount() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Payment Amount", style: TextStyle(color: Colors.grey)),
          Text(
            "${widget.orderData.currencySymbol}${widget.orderData.totalAmount.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: _handlePayment,
        child: const Text(
          "Confirm Payment",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  void _handlePayment() {
    if (_selectedPaymentMethod == 'credit_card') {
      if (!_formKey.currentState!.validate()) {
        return;
      }
      _formKey.currentState!.save();

      final last4 = _cardNumber.length >= 4
          ? _cardNumber.substring(_cardNumber.length - 4)
          : _cardNumber;

      final completedOrder = OrderModel(
        fullName: _fullName,
        address: _address,
        city: _city,
        state: _state,
        zipCode: _zipCode,
        email: _email,
        phone: _phone,
        country: _country,
        deliveryMethod: widget.orderData.deliveryMethod,
        deliveryEstimate: widget.orderData.deliveryEstimate,
        deliveryCost: widget.orderData.deliveryCost,
        paymentType: 'Credit Card',
        cardLast4: last4,
        cardExpiry: _expiryDate,
        cardholderName: _cardholderName,
        subtotal: widget.orderData.subtotal,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              OrderConfirmationScreen(orderData: completedOrder),
        ),
      );
    } else if (_selectedPaymentMethod == 'bank_transfer') {
      if (!_formKey.currentState!.validate()) {
        return;
      }
      _formKey.currentState!.save();

      final completedOrder = OrderModel(
        fullName: _fullName,
        address: _address,
        city: _city,
        state: _state,
        zipCode: _zipCode,
        email: _email,
        phone: _phone,
        country: _country,
        deliveryMethod: widget.orderData.deliveryMethod,
        deliveryEstimate: widget.orderData.deliveryEstimate,
        deliveryCost: widget.orderData.deliveryCost,
        paymentType: 'Bank Transfer',
        cardLast4: '',
        cardExpiry: '',
        cardholderName: '',
        subtotal: widget.orderData.subtotal,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              OrderConfirmationScreen(orderData: completedOrder),
        ),
      );
    }
  }
}