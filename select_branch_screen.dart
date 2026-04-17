import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:animate_do/animate_do.dart';
import '../../theme/app_theme.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import 'select_level_screen.dart' show _ProgressDots, _ContinueButton;
import 'choose_career_screen.dart' show _BackButton;

class SelectBranchScreen extends ConsumerStatefulWidget {
  const SelectBranchScreen({super.key});

  @override
  ConsumerState<SelectBranchScreen> createState() => _SelectBranchScreenState();
}

class _SelectBranchScreenState extends ConsumerState<SelectBranchScreen> {
  EngineeringBranch? _selectedBranch;

  final List<_BranchOption> _branches = [
    _BranchOption(
      branch: EngineeringBranch.cse,
      title: 'Computer Science Engineering',
      subtitle: '(CSE)',
      emoji: '💻',
      gradientColors: [Color(0xFFDBEAFE), Color(0xFF93C5FD)],
    ),
    _BranchOption(
      branch: EngineeringBranch.eee,
      title: 'Electrical Engineering',
      subtitle: '(EEE)',
      emoji: '⚡',
      gradientColors: [Color(0xFFFEF3C7), Color(0xFFFCD34D)],
    ),
    _BranchOption(
      branch: EngineeringBranch.ece,
      title: 'Electronics & Communication',
      subtitle: '(ECE)',
      emoji: '📡',
      gradientColors: [Color(0xFFEDE9FE), Color(0xFFC4B5FD)],
    ),
    _BranchOption(
      branch: EngineeringBranch.mechanical,
      title: 'Mechanical Engineering',
      subtitle: 'Design & manufacturing',
      emoji: '⚙️',
      gradientColors: [Color(0xFFD1FAE5), Color(0xFF6EE7B7)],
    ),
    _BranchOption(
      branch: EngineeringBranch.robotics,
      title: 'Robotics Engineering',
      subtitle: 'Automation & AI systems',
      emoji: '🤖',
      gradientColors: [Color(0xFFFCE7F3), Color(0xFFF9A8D4)],
    ),
    _BranchOption(
      branch: EngineeringBranch.civil,
      title: 'Civil Engineering',
      subtitle: 'Infrastructure & construction',
      emoji: '🏗️',
      gradientColors: [Color(0xFFFEF9C3), Color(0xFFFDE047)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.onboardGradient),
        child: SafeArea(
          child: Column(
            children: [
              _ProgressDots(currentStep: 3),
              const SizedBox(height: 16),

              // ── Header ─────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    _BackButton(onTap: () => context.pop()),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Engineering',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Text(
                          'Choose the branch you want to explore',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ── Branch Cards ───────────────────────────────────────────
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _branches.length,
                  itemBuilder: (context, index) {
                    final branch = _branches[index];
                    return FadeInUp(
                      delay: Duration(milliseconds: index * 70),
                      child: _BranchCard(
                        option: branch,
                        isSelected: _selectedBranch == branch.branch,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          setState(() => _selectedBranch = branch.branch);
                        },
                      ),
                    );
                  },
                ),
              ),

              // ── Finish Button ──────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _selectedBranch != null ? 1.0 : 0.4,
                  child: _ContinueButton(
                    label: "Let's Go! 🚀",
                    enabled: _selectedBranch != null,
                    onTap: _selectedBranch != null ? _onFinish : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onFinish() async {
    ref.read(onboardingProvider.notifier).setBranch(_selectedBranch!);

    final user = ref.read(firebaseAuthProvider).value;
    if (user != null) {
      await ref.read(onboardingProvider.notifier).saveToFirestore(user.uid);
    }

    if (mounted) {
      // Show success animation then navigate
      _showSuccessAndNavigate();
    }
  }

  void _showSuccessAndNavigate() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ZoomIn(
                child: const Text('🎉', style: TextStyle(fontSize: 56)),
              ),
              const SizedBox(height: 16),
              const Text(
                'Profile Complete!',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your career roadmap is being\npersonalised for you.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        context.go('/home');
      }
    });
  }
}

// ── Branch Card ───────────────────────────────────────────────────────────────

class _BranchCard extends StatefulWidget {
  final _BranchOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _BranchCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_BranchCard> createState() => _BranchCardState();
}

class _BranchCardState extends State<_BranchCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.97)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: widget.isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
            boxShadow: widget.isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.18),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    )
                  ]
                : AppShadows.sm,
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.option.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                alignment: Alignment.center,
                child: Text(widget.option.emoji,
                    style: const TextStyle(fontSize: 26)),
              ),

              const SizedBox(width: 14),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.option.title,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      widget.option.subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Selected indicator
              AnimatedScale(
                scale: widget.isSelected ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: Colors.white, size: 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BranchOption {
  final EngineeringBranch branch;
  final String title;
  final String subtitle;
  final String emoji;
  final List<Color> gradientColors;

  const _BranchOption({
    required this.branch,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.gradientColors,
  });
}
