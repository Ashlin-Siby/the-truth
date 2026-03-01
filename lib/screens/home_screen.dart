import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/gospel_content.dart';
import '../data/progress_storage.dart';
import '../models/game_models.dart';
import '../theme/app_theme.dart';
import '../widgets/choice_button.dart';
import '../widgets/message_bubble.dart';
import '../widgets/reference_card.dart';
import '../widgets/selected_answer.dart';
import 'salvation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<ConversationNode> _visibleNodes = [];
  final List<String> _visitedNodeIds = [];
  final Map<String, String> _selectedChoices = {};

  late List<Phase> _phases;
  late Map<String, ConversationNode> _nodeMap;
  late Map<String, int> _nodeToPhase;
  int _currentPhaseIndex = 0;
  int _visitedInCurrentPhase = 0;
  int _restoredCount = 0;
  bool _showChoices = false;
  bool _showTransition = false;
  bool _isRestoring = true;

  static const _phaseColors = [
    Color(0xFF4FC3F7),
    Color(0xFFFFB74D),
    Color(0xFFEF5350),
    Color(0xFF81C784),
  ];

  @override
  void initState() {
    super.initState();
    _phases = buildPhases();
    _nodeMap = {};
    _nodeToPhase = {};
    for (final phase in _phases) {
      for (final node in phase.nodes) {
        _nodeMap[node.id] = node;
        _nodeToPhase[node.id] = phase.id;
      }
    }
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final saved = await ProgressStorage.load();

    if (saved.nodeIds.isNotEmpty) {
      for (final id in saved.nodeIds) {
        final node = _nodeMap[id];
        if (node != null) {
          _visibleNodes.add(node);
          _visitedNodeIds.add(id);
        }
      }
      _selectedChoices.addAll(saved.choices);
      _currentPhaseIndex = saved.phase;
      _visitedInCurrentPhase = _visibleNodes
          .where((n) => _nodeToPhase[n.id] == _currentPhaseIndex)
          .length;
    }

    _restoredCount = _visibleNodes.length;

    if (mounted) {
      setState(() => _isRestoring = false);
    }

    if (_visibleNodes.isEmpty) {
      _addNode(_phases.first.nodes.first);
    } else {
      _jumpToBottom();
      final last = _visibleNodes.last;
      if (last.choices.isNotEmpty && !_selectedChoices.containsKey(last.id)) {
        setState(() => _showChoices = true);
        _jumpToBottom();
      } else if (last.nextNodeId != null) {
        Future.delayed(const Duration(milliseconds: 600), () {
          if (!mounted) return;
          final next = _nodeMap[last.nextNodeId];
          if (next != null) _addNode(next);
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Color get _currentColor =>
      _phaseColors[_currentPhaseIndex.clamp(0, _phaseColors.length - 1)];

  double get _overallProgress {
    final phaseWeight = 1.0 / _phases.length;
    final completedWeight = _currentPhaseIndex * phaseWeight;
    final currentPhase = _phases[_currentPhaseIndex];
    final withinPhase = _visitedInCurrentPhase / currentPhase.nodes.length;
    return (completedWeight + withinPhase * phaseWeight).clamp(0.0, 1.0);
  }

  void _addNode(ConversationNode node) {
    setState(() {
      _visibleNodes.add(node);
      _visitedNodeIds.add(node.id);
      _visitedInCurrentPhase++;
      _showChoices = false;
    });
    _saveProgress();
    _scrollToBottom();
  }

  void _saveProgress() {
    ProgressStorage.save(
      visitedNodeIds: _visitedNodeIds,
      currentPhaseIndex: _currentPhaseIndex,
      selectedChoices: _selectedChoices,
    );
  }

  void _onMessageAnimated() {
    final current = _visibleNodes.last;
    if (current.choices.isNotEmpty) {
      setState(() => _showChoices = true);
      _scrollToBottom();
    } else if (current.nextNodeId != null) {
      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        final next = _nodeMap[current.nextNodeId];
        if (next != null) _addNode(next);
      });
    } else {
      _onPhaseComplete();
    }
  }

  void _onPhaseComplete() {
    if (_currentPhaseIndex < _phases.length - 1) {
      setState(() => _showTransition = true);
      _scrollToBottom();
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!mounted) return;
        setState(() {
          _currentPhaseIndex++;
          _visitedInCurrentPhase = 0;
          _showTransition = false;
        });
        _addNode(_phases[_currentPhaseIndex].nodes.first);
      });
    } else {
      ProgressStorage.markCompleted();
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const SalvationScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      });
    }
  }

  void _onChoiceSelected(Choice choice) {
    final currentNode = _visibleNodes.last;
    setState(() {
      _selectedChoices[currentNode.id] = choice.text;
    });

    final next = _nodeMap[choice.nextNodeId];
    if (next != null) {
      _addNode(next);
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
          );
        }
      });
    });
  }

  void _jumpToBottom() {
    void doJump() {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      doJump();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        doJump();
      });
    });
    Future.delayed(const Duration(milliseconds: 300), doJump);
  }

  void _resetProgress() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.bgCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Start Over?',
            style: TextStyle(color: AppTheme.textPrimary)),
        content: const Text(
          'This will reset all your progress and start from the beginning.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: AppTheme.textSecondary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ProgressStorage.clear();
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      const HomeScreen(),
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  transitionDuration: const Duration(milliseconds: 500),
                ),
              );
            },
            child: const Text('Reset',
                style: TextStyle(color: AppTheme.doubt)),
          ),
        ],
      ),
    );
  }

  void _onMenuSelected(String value) async {
    switch (value) {
      case 'about':
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: AppTheme.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Text('The Truth',
                style: TextStyle(
                    color: AppTheme.accent, fontWeight: FontWeight.bold)),
            content: const Text(
              '"You shall know the truth, and the truth shall set you free."\n\n— John 8:32\n\nThis app walks you through the core questions of life, faith, and the Gospel — one step at a time.',
              style: TextStyle(color: AppTheme.textSecondary, height: 1.6),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Close',
                    style: TextStyle(color: AppTheme.accent)),
              ),
            ],
          ),
        );
      case 'help':
        final uri = Uri(
          scheme: 'mailto',
          path: '',
          queryParameters: {
            'subject': 'The Truth App — Help',
            'body': 'Hi, I need help with The Truth app:\n\n',
          },
        );
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        }
      case 'feedback':
        final uri = Uri(
          scheme: 'mailto',
          path: '',
          queryParameters: {
            'subject': 'The Truth App — Feedback',
            'body': '',
          },
        );
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isRestoring) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppTheme.accent),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildProgressBar(),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.only(bottom: 120),
                itemCount: _visibleNodes.length + (_showTransition ? 1 : 0),
                itemBuilder: (context, index) {
                  if (_showTransition && index == _visibleNodes.length) {
                    return _buildPhaseTransition();
                  }

                  final node = _visibleNodes[index];
                  final isLast =
                      index == _visibleNodes.length - 1 && !_showTransition;
                  final selectedText = _selectedChoices[node.id];
                  final shouldAnimate = index >= _restoredCount;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MessageBubble(
                        key: ValueKey(node.id),
                        node: node,
                        animate: shouldAnimate,
                        onFinishedAnimating:
                            isLast ? _onMessageAnimated : null,
                      ),
                      if (node.references != null &&
                          node.references!.isNotEmpty)
                        _buildReferences(node.references!),
                      if (selectedText != null)
                        SelectedAnswer(
                          key: ValueKey('answer_${node.id}'),
                          text: selectedText,
                        ),
                      if (isLast && _showChoices && node.choices.isNotEmpty)
                        _buildChoices(node.choices),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 4, 0),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppTheme.accent, _currentColor],
              ),
            ),
            child: const Icon(Icons.auto_awesome,
                color: AppTheme.bgDark, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'The Truth',
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          IconButton(
            onPressed: _resetProgress,
            icon: const Icon(Icons.refresh_rounded, size: 22),
            color: AppTheme.textSecondary,
            tooltip: 'Start over',
          ),
          PopupMenuButton<String>(
            onSelected: _onMenuSelected,
            icon: const Icon(Icons.more_vert, color: AppTheme.textSecondary),
            color: AppTheme.bgCard,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'about',
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 20, color: AppTheme.accent),
                    SizedBox(width: 12),
                    Text('About', style: TextStyle(color: AppTheme.textPrimary)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'help',
                child: Row(
                  children: [
                    Icon(Icons.help_outline, size: 20, color: AppTheme.curious),
                    SizedBox(width: 12),
                    Text('Help', style: TextStyle(color: AppTheme.textPrimary)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'feedback',
                child: Row(
                  children: [
                    Icon(Icons.chat_bubble_outline, size: 20, color: AppTheme.agree),
                    SizedBox(width: 12),
                    Text('Feedback', style: TextStyle(color: AppTheme.textPrimary)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: _overallProgress),
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOut,
          builder: (context, value, _) {
            return LinearProgressIndicator(
              value: value,
              backgroundColor: AppTheme.bgCardLight,
              valueColor: AlwaysStoppedAnimation<Color>(_currentColor),
              minHeight: 4,
            );
          },
        ),
      ),
    );
  }

  Widget _buildPhaseTransition() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    _currentColor.withValues(alpha: 0.6),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Icon(
              Icons.auto_awesome,
              color: _currentColor,
              size: 20,
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _currentColor.withValues(alpha: 0.6),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChoices(List<Choice> choices) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'YOUR RESPONSE',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...choices.asMap().entries.map((entry) => ChoiceButton(
                choice: entry.value,
                index: entry.key,
                onTap: () => _onChoiceSelected(entry.value),
              )),
        ],
      ),
    );
  }

  Widget _buildReferences(List<Reference> refs) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Icon(Icons.menu_book, color: AppTheme.textSecondary, size: 14),
                const SizedBox(width: 6),
                Text(
                  'EXPLORE MORE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textSecondary,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          ...refs.map((r) => ReferenceCard(reference: r)),
        ],
      ),
    );
  }
}
