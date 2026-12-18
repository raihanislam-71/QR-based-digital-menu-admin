# QR-Based Digital Menu Admin Panel

A Flutter admin panel application for managing a QR-based digital restaurant menu system. Built with **GetX** following a **feature-based MVC architecture**, **Firebase** (Authentication, Cloud Firestore, FCM), and **Cloudinary** for media storage.

## Features

- **Admin Dashboard**: Real-time stream of recent orders (last 24 hours) with new-order sound alerts (Web & Mobile), item availability checklists, estimated wait-time updates, and order acceptance.
- **Banner Management**: Upload, preview, and delete promotional banners stored on Cloudinary and synced with Cloud Firestore.
- **Menu Item Management**: Add, edit, delete, and filter menu items by category, with support for prices, percentage discounts, ratings, descriptions, and category autocomplete.
- **Coupon & Offer Management**: Create and manage discount coupons (flat amount or percentage, min order amount/count, per-user & total limits, start/end dates, live status badges) and send FCM topic notifications (`all_users`).
- **Table QR Code Generator**: Generate table-specific QR codes (`https://digitalmanu.com?table=<number>`) and share them as PNG images.
- **Authentication & Profile**: Email/password login and signup via Firebase Auth, plus an admin profile screen.
- **Responsive Layout**: Adaptive UI across Mobile, Tablet, and Web.

## Tech Stack

- **Framework**: Flutter (Dart SDK `^3.10.4`)
- **State Management & Routing**: `get` (`GetBuilder` / `Obx`, `GetMaterialApp`, `Bindings`)
- **Backend & Database**: `firebase_core`, `firebase_auth`, `cloud_firestore`
- **Media Storage**: Cloudinary REST API (`http`, `crypto`, `file_picker`, `cached_network_image`)
- **Notifications & Audio**: `googleapis_auth` (FCM v1), `audioplayers`, `flutter_ringtone_player`
- **QR & Sharing**: `qr_flutter`, `share_plus`, `path_provider`
- **Environment Config**: `flutter_dotenv`

## Project Structure

```text
lib/
├── main.dart
├── firebase_options.dart
├── core/
│   ├── config/          # Colors, themes, text styles, assets, API endpoints
│   ├── routes/          # GetX route names & GetPage bindings
│   ├── services/        # Shared Cloudinary upload/delete service
│   ├── utils/           # Responsive helper & GetX snackbar helper
│   └── widgets/         # Reusable AppBar, FAB, dialogs, image box, text fields
└── modules/
    ├── auth/            # Login, signup, session check
    ├── navigation/      # Bottom curved navigation bar
    ├── dashboard/       # Live orders & order processing dialog
    ├── banner/          # Banner grid, upload & image preview
    ├── menu/            # Menu items, category bar, add/edit/delete
    ├── coupon/          # Coupon list, live status cards & add coupon + FCM
    ├── qr_code/         # Table QR generator & app download QR
    └── profile/         # Admin profile & signout
```

## Setup & Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd QR-based-digital-menu-admin
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure environment variables**
   Create a `.env` file in the project root (already listed in `pubspec.yaml` assets):
   ```env
   CLOUDINARY_CLOUD_NAME=your_cloud_name
   CLOUDINARY_API_KEY=your_api_key
   CLOUDINARY_API_SECRET=your_api_secret

   # Optional: required only for sending FCM push notifications when adding coupons
   FCM_PROJECT_ID=your_firebase_project_id
   FCM_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
   FCM_CLIENT_EMAIL=your_service_account_email
   FCM_CLIENT_ID=your_client_id
   ```

4. **Firebase Configuration**
   Ensure `lib/firebase_options.dart` is configured for your Firebase project (via `flutterfire configure`).

5. **Run the app**
   ```bash
   flutter run
   ```
