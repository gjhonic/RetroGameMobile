import 'package:flutter/material.dart';

import '../../../core/widgets/placeholder_tab_body.dart';

/// Заглушка вкладки «Уведомления» — контент появится позже.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderTabBody(
      icon: Icons.notifications_none_rounded,
      message: 'Уведомлений пока нет',
    );
  }
}
