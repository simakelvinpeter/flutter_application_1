Checkout Application

Name: Sima Kelvin
Course: Mobile Application Course Assignment

A Flutter checkout application with shipping address, delivery options, payment processing, and order confirmation screens.

Features

1. Checkout screen with shipping address form
2. Multiple delivery options (Standard & White Glove)
3. Payment screen with Credit Card and Bank Transfer options
4. Order confirmation with full order summary
5. Multi-currency support (USD, TZS, NGN, TRY)
6. Form validation with Luhn algorithm for card numbers

Screenshots

1. Checkout Screen
The checkout screen allows users to enter their shipping details including name, email, phone number, country, city, state, and ZIP code.

![Checkout Screen](screenshots/checkout.png)

2. Delivery Options
Users can choose between Standard Delivery (Free) or White Glove Service (Premium handling & setup).

![Delivery Options](screenshots/checkout1.png)

3. Payment Screen
The payment screen supports Credit/Debit Card payments with Mastercard, Visa, and Verve. Users enter card details including name, card number, expiry date, CVV, and postal code.

![Payment Screen](screenshots/payment.png)

4. Order Confirmation - Payment Success
After successful payment, users see a confirmation screen with order details including customer information and shipping address.

![Order Confirmation](screenshots/Payment%20success%20.png)

5. Order Confirmation - Order Summary
The order summary shows delivery method, estimated delivery date, payment information, subtotal, delivery cost, and total amount.

![Order Summary](screenshots/payment%20success1.png)

Getting Started

Prerequisites
1. Flutter SDK
2. Dart SDK

Installation

1. Clone the repository
git clone https://github.com/simakelvinpeter/flutter_application_1.git

2. Install dependencies
flutter pub get

3. Run the application
flutter run

Project Structure

lib/
├── main.dart
├── models/
│   └── order_model.dart
├── screens/
│   ├── checkout_screen.dart
│   ├── payment_screen.dart
│   └── order_confirmation_screen.dart
└── widgets/

Technologies Used

1. Flutter
2. Dart
3. intl_phone_field package

License

This project is for educational purposes.
