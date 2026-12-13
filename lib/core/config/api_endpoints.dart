import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiEndpoints {
  ApiEndpoints._();

  // Cloudinary
  static String get cloudinaryCloudName =>
      dotenv.env['CLOUDINARY_CLOUD_NAME'] ?? '';
  static String get cloudinaryApiKey =>
      dotenv.env['CLOUDINARY_API_KEY'] ?? '';
  static String get cloudinaryApiSecret =>
      dotenv.env['CLOUDINARY_API_SECRET'] ?? '';

  static String get cloudinaryUploadUrl =>
      'https://api.cloudinary.com/v1_1/$cloudinaryCloudName/image/upload';
  static String get cloudinaryDestroyUrl =>
      'https://api.cloudinary.com/v1_1/$cloudinaryCloudName/image/destroy';

  static const String bannerUploadPreset = 'banner-preset';
  static const String menuUploadPreset = 'manu-item-preset';

  // Firestore collections
  static const String ordersCollection = 'orders';
  static const String bannersCollection = 'banners';
  static const String menuItemsCollection = 'manu_item';
  static const String couponsCollection = 'coupons';
  static const String notificationsCollection = 'notifications';

  // Notification sound (Web)
  static const String webNotificationSoundUrl =
      'https://cdn.jsdelivr.net/npm/whatsapp-notification-sound@1.0.0/notification.mp3';

  // QR & Download URLs
  static const String menuBaseUrl = 'https://digitalmanu.com?table=';
  static const String downloadAppUrl =
      'https://drive.google.com/file/d/1VaJED28N366Tglpxg7qRoqsoP2AL6wfx/view?usp=sharing';

  // FCM
  static String fcmSendUrl(String projectId) =>
      'https://fcm.googleapis.com/v1/projects/$projectId/messages:send';
  static const String fcmMessagingScope =
      'https://www.googleapis.com/auth/firebase.messaging';

  // FCM Service Account from .env (keeps secrets out of source code)
  static String get fcmProjectId => dotenv.env['FCM_PROJECT_ID'] ?? '';
  static String get fcmPrivateKey =>
      (dotenv.env['FCM_PRIVATE_KEY'] ?? '').replaceAll(r'\n', '\n');
  static String get fcmClientEmail => dotenv.env['FCM_CLIENT_EMAIL'] ?? '';
  static String get fcmClientId => dotenv.env['FCM_CLIENT_ID'] ?? '';
}
