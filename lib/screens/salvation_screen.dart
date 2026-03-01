import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/progress_storage.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class SalvationScreen extends StatefulWidget {
  const SalvationScreen({super.key});

  @override
  State<SalvationScreen> createState() => _SalvationScreenState();
}

class _SalvationScreenState extends State<SalvationScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _crossController;
  late AnimationController _textController;
  late Animation<double> _crossScale;
  late Animation<double> _crossGlow;
  late Animation<double> _textFade;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 5));

    _crossController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _crossScale = CurvedAnimation(
      parent: _crossController,
      curve: Curves.elasticOut,
    );
    _crossGlow = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _textFade = CurvedAnimation(
      parent: _textController,
      curve: Curves.easeIn,
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      _crossController.forward();
      _confettiController.play();
    });
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) _textController.forward();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _crossController.dispose();
    (_crossGlow as AnimationController).dispose();
    _textController.dispose();
    super.dispose();
  }

  void _startOver() {
    ProgressStorage.clear();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  Future<void> _shareFeedback() async {
    final uri = Uri(
      scheme: 'mailto',
      path: '',
      queryParameters: {
        'subject': 'The Truth App — Feedback',
        'body': 'I just finished The Truth app and wanted to share:\n\n',
      },
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _buildCross(),
                  const SizedBox(height: 32),
                  _buildMessage(),
                  const SizedBox(height: 32),
                  _buildNextSteps(),
                  const SizedBox(height: 32),
                  _buildActions(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              maxBlastForce: 5,
              minBlastForce: 2,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              gravity: 0.1,
              colors: const [
                AppTheme.accent,
                AppTheme.accentLight,
                Colors.white,
                AppTheme.agree,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.3),
          radius: 1.2,
          colors: [
            AppTheme.accent.withValues(alpha: 0.15),
            AppTheme.bgDark,
          ],
        ),
      ),
    );
  }

  Widget _buildCross() {
    return AnimatedBuilder(
      animation: _crossGlow as AnimationController,
      builder: (context, child) {
        return ScaleTransition(
          scale: _crossScale,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.accent.withValues(
                      alpha:
                          0.3 +
                          0.2 *
                              (_crossGlow as AnimationController).value),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(
              child: Text(
                '✝',
                style: TextStyle(
                  fontSize: 100,
                  color: AppTheme.accent,
                  shadows: [
                    Shadow(
                      color: AppTheme.accent.withValues(
                          alpha:
                              0.5 +
                              0.5 *
                                  (_crossGlow as AnimationController).value),
                      blurRadius: 30,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMessage() {
    return FadeTransition(
      opacity: _textFade,
      child: Column(
        children: [
          Text(
            'The Truth Revealed',
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppTheme.accent,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your price has been paid.\nNow live for Him!',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 20,
              color: AppTheme.textPrimary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppTheme.bgCard,
              border: Border.all(
                color: AppTheme.accent.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              '"For God so loved the world that He gave His only begotten Son, '
              'that whoever believes in Him should not perish but have everlasting life."\n\n'
              '— John 3:16',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: AppTheme.textSecondary,
                fontStyle: FontStyle.italic,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextSteps() {
    return FadeTransition(
      opacity: _textFade,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'NEXT STEPS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.accent,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildResourceTile(
            'I just accepted Jesus — Now what?',
            'https://www.gotquestions.org/just-accepted-Jesus.html',
            Icons.article_outlined,
            AppTheme.curious,
          ),
          _buildResourceTile(
            'Find a church near you',
            'https://www.gotquestions.org/find-local-church.html',
            Icons.church,
            AppTheme.agree,
          ),
          _buildResourceTile(
            'Start reading the Bible',
            'https://www.gotquestions.org/start-reading-Bible.html',
            Icons.menu_book,
            AppTheme.accent,
          ),
          _buildResourceTile(
            'Next Steps — Video Guide',
            'https://www.youtube.com/watch?v=lbbzExYwHv0',
            Icons.play_circle_outline,
            const Color(0xFFFF0000),
          ),
        ],
      ),
    );
  }

  Widget _buildResourceTile(
      String title, String url, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final uri = Uri.parse(url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: color.withValues(alpha: 0.08),
              border: Border.all(color: color.withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
                Icon(Icons.open_in_new,
                    color: color.withValues(alpha: 0.5), size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions() {
    return FadeTransition(
      opacity: _textFade,
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _shareFeedback,
              icon: const Icon(Icons.chat_bubble_outline),
              label: const Text('Ask a Question / Share Feedback'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accent,
                foregroundColor: AppTheme.bgDark,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _startOver,
              icon: const Icon(Icons.refresh),
              label: const Text('Start Over'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.textSecondary,
                side: BorderSide(
                    color: AppTheme.textSecondary.withValues(alpha: 0.3)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
