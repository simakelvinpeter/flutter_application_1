# Checkout Application

**Name:** Sima Kelvin  
**Course:** Mobile Application Course Assignment

A Flutter checkout application with shipping address, delivery options, payment processing, and order confirmation screens.

## Features

- Checkout screen with shipping address form
- Multiple delivery options (Standard & White Glove)
- Payment screen with Credit Card and Bank Transfer options
- Order confirmation with full order summary
- Multi-currency support (USD, TZS, NGN, TRY)
- Form validation with Luhn algorithm for card numbers

## Screenshots

| Checkout Screen | Payment Screen | Order Confirmation |
|:---------------:|:--------------:|:------------------:|
| ![Checkout](screenshots/checkout.png) | ![Payment](screenshots/payment.png) | ![Confirmation](screenshots/confirmation.png) |

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK

### Installation

1. Clone the repository
```bash
git clone https://github.com/simakelvinpeter/flutter_application_1.git
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the application
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart
├── models/
│   └── order_model.dart
├── screens/
│   ├── checkout_screen.dart
│   ├── payment_screen.dart
│   └── order_confirmation_screen.dart
└── widgets/
```

## Technologies Used

- Flutter
- Dart
- intl_phone_field package

## License

This project is for educational purposes.
