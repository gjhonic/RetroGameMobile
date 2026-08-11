import 'package:flutter/material.dart';

import '../../../core/widgets/placeholder_tab_body.dart';

/// Заглушка вкладки «Новости» — контент появится позже.
class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderTabBody(
      icon: Icons.article_outlined,
      message: 'Новости появятся позже',
    );
  }
}
