import 'package:coffee_shop_applications/controllers/coffee_controller.dart';
import 'package:coffee_shop_applications/models/app_notification.dart';
import 'package:coffee_shop_applications/res/color.dart';
import 'package:coffee_shop_applications/views/widgets/app_widgets/bottomnavigationbar_widgets.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Shows recent cart and order updates.
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    // Wait until the route is built before updating reactive notification state.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Get.find<CoffeeController>().markNotificationsAsRead();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CoffeeController>();

    return Scaffold(
      backgroundColor: const Color(0xffFAFAFA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 24, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Notifications',
                    style: TextStyle(
                      color: Color(0xff2A2A2A),
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Stay updated on your orders',
                    style: TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                final notifications = controller.notifications;
                if (notifications.isEmpty) {
                  return const _EmptyNotifications();
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  itemCount: notifications.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return _NotificationCard(notification: notification);
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottombavigationbarWidgets(),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.notification});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    final isOrder = notification.type == AppNotificationType.orderConfirmed;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              isOrder ? Icons.check_circle_outline : Icons.local_cafe_outlined,
              color: AppColor.primaryColor,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: const TextStyle(
                    color: Color(0xff2A2A2A),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  notification.message,
                  style: const TextStyle(
                    color: Color(0xff8D8D8D),
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatTime(notification.createdAt),
                  style: const TextStyle(
                    color: Color(0xffA2A2A2),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final localTime = dateTime.toLocal();
    final hour = localTime.hour % 12 == 0 ? 12 : localTime.hour % 12;
    final minute = localTime.minute.toString().padLeft(2, '0');
    final period = localTime.hour < 12 ? 'AM' : 'PM';
    return '${localTime.month}/${localTime.day} • $hour:$minute $period';
  }
}

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.notifications_none_rounded,
              size: 64,
              color: AppColor.primaryColor.withValues(alpha: 0.65),
            ),
            const SizedBox(height: 16),
            const Text(
              'No notifications yet',
              style: TextStyle(
                color: Color(0xff2A2A2A),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Updates about your cart and orders will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
