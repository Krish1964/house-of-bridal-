# House of Bridal

A fresh Flutter application for bridal outfit rental and boutique business management.

## App foundation
- Clean House of Bridal app shell and blush/rose visual theme
- Dashboard overview for revenue, bookings, pending balances and returns
- Main navigation for Home, Inventory, Bookings, Customers and Accounts
- Initial widget smoke tests for dashboard and navigation
- Android APK build workflow through GitHub Actions

## Build locally
```bash
flutter pub get
flutter test
flutter analyze
flutter run
```

## Android release
```bash
flutter build apk --release
```

## Development roadmap
1. Inventory catalogue: photos, item codes, sizes, colours, rental rates and availability
2. Booking management: calendar, reservations, pickup/return, deposits and reminders
3. Customer records: contact details, preferences, measurements and booking history
4. Billing: invoices, discounts, advances, balance payments and PDF receipts
5. Accounts: income, expenses, cash/bank and profit-loss reports
6. Staff accounts, roles and activity history
7. WhatsApp notifications and customer communication
8. Secure sign-in, local database, backup and cloud sync
9. Shop settings, branding and invoice configuration

## Status
This is the clean-start foundation. The current screens establish the app structure and navigation; full business workflows, persistent data storage, authentication, external integrations and production release checks are not yet complete.
