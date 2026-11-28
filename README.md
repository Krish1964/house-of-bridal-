# House of Bridal

Flutter business-management app for a bridal outfit rental and boutique.

## Implemented in this branch
- Dashboard totals calculated from saved business records.
- Inventory records: outfit name, category, SKU, size, colour, pricing, deposit, status, photo URL and notes.
- Booking records: customer, phone, outfit, pickup/return dates, total, advance, status and notes.
- Booking date validation and basic same-outfit overlapping-date conflict check.
- Customer records: contact details, address, measurements and preferences.
- Accounts records for income and expenses, with net recorded income summary.
- Local persistence on the device using SharedPreferences.
- Edit and delete actions for records.
- Printable PDF booking invoice with total, advance and balance.
- JSON backup export by copying the data to the device clipboard.
- Android APK build workflow and widget smoke tests.

## Run and test
\`\`\`bash
flutter pub get
flutter test
flutter analyze
flutter run
\`\`\`

## Android release
\`\`\`bash
flutter build apk --release
\`\`\`

## Important current limitations
- Data is stored locally on one device. It is not cloud-synced between phones.
- Backup currently copies JSON to the clipboard; restore/import and scheduled backups are not yet implemented.
- Outfit photo URL is stored as text; camera/gallery upload is not yet implemented.
- Booking conflict checking is a basic same-name/date overlap check, not a full inventory reservation engine.
- Invoice uses default shop branding; shop profile, tax/GST configuration and custom invoice numbering are not yet implemented.
- WhatsApp automation, payment gateway, staff login/permissions, biometric lock and online customer booking require additional integrations and setup.

Do not treat a successful APK build as proof that every planned integration is production-ready.
