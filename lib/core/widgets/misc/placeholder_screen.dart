import 'package:flutter/material.dart';
import '../../theme/app_text_styles.dart';

/// Temporary stand-in for a screen that hasn't been built yet in this
/// phase. Lets app_router.dart declare every route from Section 6's
/// nav map now, without waiting for every screen to exist.
/// Delete usages of this as each real phase lands.
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('$title — coming in a later phase', style: AppTextStyles.body),
      ),
    );
  }
}
