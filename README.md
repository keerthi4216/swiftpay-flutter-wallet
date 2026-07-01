# SwiftPay — Flutter Wallet App

## About
A modern FinTech wallet application built with Flutter,
featuring a clean dark UI with purple/teal color palette.
Inspired by digital payment apps like Google Pay but with
a completely original UI/UX design.

## Login Credentials
- MPIN: **1234**
- Or tap Fingerprint / Face ID for instant demo login

## Setup Instructions

### Prerequisites
- Flutter SDK (latest stable)
- Android Studio or VS Code
- Android device or emulator

### Installation Steps
1. Clone the repository
   git clone <your-github-repo-url>

2. Navigate to project folder
   cd wallet_app

3. Install dependencies
   flutter pub get

4. Run the app
   flutter run

## Features
- Login with MPIN, Fingerprint (UI), Face ID (UI)
- Home dashboard with balance card and quick actions
- Send Money with recent contacts and form validation
- Bank Transfer with NEFT/IMPS/RTGS support UI
- Mobile Recharge with operator selection and plans
- Bill Payment with 6 bill type categories
- Cash Withdrawal with quick amount selector
- Transaction History with search and status filter
- Scan & Pay with animated QR scanner
- Profile screen with KYC status and logout

## Tech Stack
- Flutter latest stable
- Dart
- Material 3 Design
- Google Fonts (Poppins)
- Local dummy data only
- No backend
- No Firebase

## Folder Structure
lib/
├── data/
│   └── dummy_data.dart
├── models/
│   └── transaction.dart
├── screens/
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── send_money_screen.dart
│   ├── bank_transfer_screen.dart
│   ├── mobile_recharge_screen.dart
│   ├── bill_payment_screen.dart
│   ├── cash_withdrawal_screen.dart
│   ├── transaction_history_screen.dart
│   ├── profile_screen.dart
│   └── scan_pay_screen.dart
├── theme/
│   └── app_theme.dart
├── widgets/
│   ├── custom_button.dart
│   └── success_dialog.dart
└── main.dart

## APK
The release APK is included in the repository.

## Developer
Name: Keerthana G
Assessment: Flutter Developer — RITS Software