import '../di/service_locator.dart';
import '../services/notification_service.dart';

class AppInitializer {
  static Future<void> initialize() async {
    await ServiceLocator.setup();
    await NotificationService().initialize();
  }
}
