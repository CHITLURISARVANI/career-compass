import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:animate_do/animate_do.dart';
import '../../theme/app_theme.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';

class SelectLevelScreen extends ConsumerStatefulWidget {
  const SelectLevelScreen({super.key});

  @override
  ConsumerState<SelectLevelScreen> createState() => _SelectLevelScreenState();
}

class _SelectLevelScreenState extends ConsumerState<SelectLevelScreen> {
  UserLevel? _selectedLevel;

  final List<_LevelOption> _levels = [
    _LevelOption(
      level: UserLevel.beginner,
      title: 'Beginner',
      subtitle: 'Start learning the basics',
      emoji: '👶',
      gradientColors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)],
    ),
    _LevelOption(
      level: UserLevel.amateur,
      title: 'Amateur',
      subtitle: 'Some knowledge already',
      emoji: '🧑‍🎓',
      gradientColors: [Color(0xFFDBEAFE), Color(0xFFBFDBFE)],
    ),
    _LevelOption(
      level: UserLevel.advanced,
      title: 'Advanced',
      subtitle: 'Strong foundation, go deeper',
      emoji: '🚀',
      gradientColors: [Color(0xFFD1FAE5), Color(0xFFA7F3D0)],
    ),
    _LevelOption(
      level: UserLevel.mba,
      title: 'MBA',
      subtitle: 'Advanced level guidance',
      emoji: '🧠',
      gradientColors: [Color(0xFFEDE9FE), Color(0xFFDDD6FE)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.onboardGradient),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Progress Dots ──────────────────────────────────────────
              _ProgressDots(currentStep: 1),

              const SizedBox(height: 16),

              // ── Header ─────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: FadeInDown(
                  child: Text(
                    'Choose Your Level',
                    style: Theme.of(context).textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Select your current knowledge level',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 24),

              // ── Level Cards ────────────────────────────────────────────
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _levels.length,
                  itemBuilder: (context, index) {
                    final option = _levels[index];
                    final isSelected = _selectedLevel == option.level;

                    return FadeInUp(
                      delay: Duration(milliseconds: index * 80),
                      child: _LevelCard(
                        option: option,
                        isSelected: isSelected,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          setState(() => _selectedLevel = option.level);
                        },
                      ),
                    );
                  },
                ),
              ),

              // ── Continue Button ────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _selectedLevel != null ? 1.0 : 0.4,
                  child: _ContinueButton(
                    label: 'Continue →',
                    enabled: _selectedLevel != null,
                    onTap: _selectedLevel != null ? _onContinue : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onContinue() {
    ref.read(onboardingProvider.notifier).setLevel(_selectedLevel!);
    context.push('/onboarding/career');
  }
}

// ── Level Card ────────────────────────────────────────────────────────────────

class _LevelCard extends StatefulWidget {
  final _LevelOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _LevelCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_LevelCard> createState() => _LevelCardState();
}

class _LevelCardState extends State<_LevelCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: widget.isSelected
                  ? AppColors.primary
                  : Colors.transparent,
              width: 2,
            ),
            boxShadow: widget.isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.2),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : AppShadows.sm,
          ),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: widget.option.gradientColors,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                alignment: Alignment.center,
                child: Text(
                  widget.option.emoji,
                  style: const TextStyle(fontSize: 28),
                ),
              ),

              const SizedBox(width: 16),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.option.title,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.option.subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Selected check
              AnimatedScale(
                scale: widget.isSelected ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Shared Widgets ────────────────────────────────────────────────────────────

class _ProgressDots extends StatelessWidget {
  final int currentStep; // 1, 2, or 3

  const _ProgressDots({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          final isActive = index + 1 == currentStep;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: isActive ? 24 : 8,
            height: 4,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : AppColors.primaryMid,
              borderRadius: BorderRadius.circular(4),
            ),
          );
        }),
      ),
    );
  }
}

class _ContinueButton extends StatefulWidget {
  final String label;
  final bool enabled;
  final VoidCallback? onTap;

  const _ContinueButton({
    required this.label,
    required this.enabled,
    this.onTap,
  });

  @override
  State<_ContinueButton> createState() => _ContinueButtonState();
}

class _ContinueButtonState extends State<_ContinueButton>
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
      onTapDown: widget.enabled ? (_) => _ctrl.forward() : null,
      onTapUp: widget.enabled
          ? (_) {
              _ctrl.reverse();
              HapticFeedback.mediumImpact();
              widget.onTap?.call();
            }
          : null,
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width: double.infinity,
          height: 52,
          decoration: BoxDecoration(
            gradient: widget.enabled
                ? AppColors.primaryGradient
                : const LinearGradient(
                    colors: [AppColors.primaryMid, AppColors.primaryMid])
,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            boxShadow: widget.enabled
                ? AppShadows.primaryShadow(0.3)
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Data Model ────────────────────────────────────────────────────────────────

class _LevelOption {
  final UserLevel level;
  final String title;
  final String subtitle;
  final String emoji;
  final List<Color> gradientColors;

  const _LevelOption({
    required this.level,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.gradientColors,
  });
}
