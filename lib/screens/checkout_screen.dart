import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../models/order_model.dart';
import 'payment_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String _selectedDelivery = 'standard';

  late String _fullName = '';
  late String _email = '';
  late String _phone = '';
  late final String _address = '';
  late String _city = '';
  late String _state = '';
  late String _zipCode = '';
  late String _country = 'TR';

  final Map<String, Map<String, dynamic>> _currencyData = {
    'US': {'symbol': '\$', 'name': 'USD', 'whiteGlovePrice': 50.00},
    'TZ': {'symbol': 'TSh', 'name': 'TZS', 'whiteGlovePrice': 50000.00},
    'NG': {'symbol': '₦', 'name': 'NGN', 'whiteGlovePrice': 25000.00},
    'TR': {'symbol': '₺', 'name': 'TRY', 'whiteGlovePrice': 1500.00},
  };

  String get _currencySymbol => _currencyData[_country]?['symbol'] ?? '\$';
  double get _whiteGlovePrice => _currencyData[_country]?['whiteGlovePrice'] ?? 50.00;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Check Out"),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildAddressForm(),
              const SizedBox(height: 24),
              _buildDeliveryOptions(),
              const SizedBox(height: 24),
              _buildContinueButton(),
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
          onSaved: (value) => _country = value ?? 'TR',
          initialValue: _country,
          decoration: const InputDecoration(
            labelText: "Country *",
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: "US", child: Text("United States")),
            DropdownMenuItem(value: "TZ", child: Text("Tanzania")),
            DropdownMenuItem(value: "NG", child: Text("Nigeria")),
            DropdownMenuItem(value: "TR", child: Text("Turkey")),
          ],
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _country = value;
              });
            }
          },
          validator: (value) => value == null ? "Country required" : null,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                onSaved: (value) => _city = value ?? '',
                decoration: const InputDecoration(
                  labelText: "City",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: TextFormField(
                onSaved: (value) => _state = value ?? '',
                decoration: const InputDecoration(
                  labelText: "State",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: TextFormField(
                onSaved: (value) => _zipCode = value ?? '',
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "ZIP",
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDeliveryOptions() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Delivery Options",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            RadioListTile<String>(
              value: 'standard',
              groupValue: _selectedDelivery,
              onChanged: (value) {
                setState(() {
                  _selectedDelivery = value!;
                });
              },
              title: const Text("Standard Delivery"),
              subtitle: const Text("Free"),
              secondary: Text(
                "${_currencySymbol}0.00",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),
            RadioListTile<String>(
              value: 'white_glove',
              groupValue: _selectedDelivery,
              onChanged: (value) {
                setState(() {
                  _selectedDelivery = value!;
                });
              },
              title: const Text("White Glove Service"),
              subtitle: const Text("Premium handling & setup"),
              secondary: Text(
                "$_currencySymbol${_whiteGlovePrice.toStringAsFixed(2)}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: _handleContinue,
        child: const Text(
          "Continue to Payment",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  void _handleContinue() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Selected Delivery: ${_selectedDelivery == 'standard' ? 'Standard Delivery' : 'White Glove Service'}",
          ),
        ),
      );

      final orderData = OrderModel(
        fullName: _fullName,
        address: _address,
        city: _city,
        state: _state,
        zipCode: _zipCode,
        email: _email,
        phone: _phone,
        country: _country,
        deliveryMethod: _selectedDelivery == 'standard'
            ? 'Standard Delivery'
            : 'White Glove Service',
        deliveryEstimate: _selectedDelivery == 'standard'
            ? 'Est. Oct 28 - Nov 2'
            : 'Est. Oct 25 - 27',
        deliveryCost: _selectedDelivery == 'standard' ? 0 : _whiteGlovePrice,
        paymentType: '',
        cardLast4: '',
        cardExpiry: '',
        cardholderName: '',
        subtotal: 11000,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PaymentScreen(orderData: orderData),
        ),
      );
    }
  }
}