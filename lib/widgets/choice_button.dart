import 'package:flutter/material.dart';
import '../models/game_models.dart';
import '../theme/app_theme.dart';

class ChoiceButton extends StatefulWidget {
  final Choice choice;
  final VoidCallback onTap;
  final int index;

  const ChoiceButton({
    super.key,
    required this.choice,
    required this.onTap,
    required this.index,
  });

  @override
  State<ChoiceButton> createState() => _ChoiceButtonState();
}

class _ChoiceButtonState extends State<ChoiceButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<Offset> _slideIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideIn = Tween<Offset>(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: 100 * widget.index), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color get _choiceColor {
    switch (widget.choice.type) {
      case ChoiceType.agree:
        return AppTheme.agree;
      case ChoiceType.doubt:
        return AppTheme.doubt;
      case ChoiceType.curious:
        return AppTheme.curious;
      case ChoiceType.neutral:
        return AppTheme.neutral;
    }
  }

  IconData get _choiceIcon {
    switch (widget.choice.type) {
      case ChoiceType.agree:
        return Icons.thumb_up_outlined;
      case ChoiceType.doubt:
        return Icons.help_outline;
      case ChoiceType.curious:
        return Icons.explore_outlined;
      case ChoiceType.neutral:
        return Icons.more_horiz;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeIn,
      child: SlideTransition(
        position: _slideIn,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _choiceColor.withValues(alpha: 0.6),
                    width: 1.5,
                  ),
                  color: _choiceColor.withValues(alpha: 0.08),
                ),
                child: Row(
                  children: [
                    Icon(_choiceIcon, color: _choiceColor, size: 22),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.choice.text,
                        style: TextStyle(
                          fontSize: 15,
                          color: _choiceColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: _choiceColor.withValues(alpha: 0.5),
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
