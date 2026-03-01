import 'package:flutter/material.dart';
import '../models/game_models.dart';
import '../theme/app_theme.dart';

class MessageBubble extends StatefulWidget {
  final ConversationNode node;
  final VoidCallback? onFinishedAnimating;
  final bool animate;

  const MessageBubble({
    super.key,
    required this.node,
    this.onFinishedAnimating,
    this.animate = true,
  });

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animate
          ? const Duration(milliseconds: 600)
          : Duration.zero,
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideIn = Tween<Offset>(
      begin: widget.animate ? const Offset(0, 0.15) : Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward().then((_) {
      widget.onFinishedAnimating?.call();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color get _accentColor {
    switch (widget.node.type) {
      case NodeType.question:
        return AppTheme.curious;
      case NodeType.proof:
        return AppTheme.doubt;
      case NodeType.analogy:
        return AppTheme.neutral;
      case NodeType.revelation:
        return AppTheme.accent;
      case NodeType.insight:
        return AppTheme.agree;
      case NodeType.narrator:
        return AppTheme.textSecondary;
    }
  }

  IconData get _typeIcon {
    switch (widget.node.type) {
      case NodeType.question:
        return Icons.help_outline;
      case NodeType.proof:
        return Icons.science;
      case NodeType.analogy:
        return Icons.lightbulb_outline;
      case NodeType.revelation:
        return Icons.auto_awesome;
      case NodeType.insight:
        return Icons.visibility;
      case NodeType.narrator:
        return Icons.menu_book;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isReveal = widget.node.type == NodeType.revelation;

    return FadeTransition(
      opacity: _fadeIn,
      child: SlideTransition(
        position: _slideIn,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: isReveal
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.accent.withValues(alpha: 0.15),
                      AppTheme.bgCard,
                    ],
                  )
                : null,
            color: isReveal ? null : AppTheme.bgCard,
            border: widget.node.isKeyMoment
                ? Border.all(color: AppTheme.accent.withValues(alpha: 0.5), width: 1.5)
                : null,
            boxShadow: [
              BoxShadow(
                color: (isReveal ? AppTheme.accent : _accentColor)
                    .withValues(alpha: 0.1),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(_typeIcon, color: _accentColor, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    _typeLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: _accentColor,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                widget.node.message,
                style: TextStyle(
                  fontSize: isReveal ? 17 : 16,
                  color: AppTheme.textPrimary,
                  height: 1.6,
                  fontWeight: isReveal ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _typeLabel {
    switch (widget.node.type) {
      case NodeType.question:
        return 'QUESTION';
      case NodeType.proof:
        return 'EVIDENCE';
      case NodeType.analogy:
        return 'ANALOGY';
      case NodeType.revelation:
        return 'REVELATION';
      case NodeType.insight:
        return 'INSIGHT';
      case NodeType.narrator:
        return 'GUIDE';
    }
  }
}
