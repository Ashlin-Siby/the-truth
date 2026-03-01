import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/game_models.dart';
import '../theme/app_theme.dart';

class ReferenceCard extends StatelessWidget {
  final Reference reference;

  const ReferenceCard({super.key, required this.reference});

  Color get _color {
    switch (reference.type) {
      case ReferenceType.article:
        return AppTheme.curious;
      case ReferenceType.video:
        return const Color(0xFFFF0000);
      case ReferenceType.bible:
        return AppTheme.accent;
    }
  }

  IconData get _icon {
    switch (reference.type) {
      case ReferenceType.article:
        return Icons.article_outlined;
      case ReferenceType.video:
        return Icons.play_circle_outline;
      case ReferenceType.bible:
        return Icons.menu_book;
    }
  }

  String get _label {
    switch (reference.type) {
      case ReferenceType.article:
        return 'ARTICLE';
      case ReferenceType.video:
        return 'VIDEO';
      case ReferenceType.bible:
        return 'SCRIPTURE';
    }
  }

  Future<void> _launch() async {
    final uri = Uri.parse(reference.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _launch,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: _color.withValues(alpha: 0.08),
              border: Border.all(color: _color.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Icon(_icon, color: _color, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _label,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: _color,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        reference.title,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.open_in_new,
                  color: _color.withValues(alpha: 0.6),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
