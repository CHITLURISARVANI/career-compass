import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:animate_do/animate_do.dart';
import '../../theme/app_theme.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import 'select_level_screen.dart' show _ProgressDots, _ContinueButton;

class ChooseCareerScreen extends ConsumerStatefulWidget {
  const ChooseCareerScreen({super.key});

  @override
  ConsumerState<ChooseCareerScreen> createState() => _ChooseCareerScreenState();
}

class _ChooseCareerScreenState extends ConsumerState<ChooseCareerScreen> {
  CareerPath? _selectedPath;

  final List<_CareerOption> _fullWidthPaths = [
    _CareerOption(
      path: CareerPath.engineering,
      title: 'Engineering',
      subtitle: 'Build, design & innovate',
      emoji: '⚙️',
      gradientColors: [Color(0xFFEEF2FF), Color(0xFFC7D2FE)],
      hasBranches: true,
    ),
    _CareerOption(
      path: CareerPath.btech,
      title: 'BTech',
      subtitle: 'Bachelor of Technology',
      emoji: '🎓',
      gradientColors: [Color(0xFFEDE9FE), Color(0xFFDDD6FE)],
      hasBranches: false,
    ),
    _CareerOption(
      path: CareerPath.law,
      title: 'Law',
      subtitle: 'Legal studies & practice',
      emoji: '⚖️',
      gradientColors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)],
      hasBranches: false,
    ),
  ];

  final List<_CareerOption> _gridPaths = [
    _CareerOption(
      path: CareerPath.mca,
      title: 'MCA',
      subtitle: '',
      emoji: '💻',
      gradientColors: [Color(0xFFDBEAFE), Color(0xFFBFDBFE)],
      hasBranches: false,
    ),
    _CareerOption(
      path: CareerPath.ca,
      title: 'CA',
      subtitle: '',
      emoji: '📊',
      gradientColors: [Color(0xFFD1FAE5), Color(0xFFA7F3D0)],
      hasBranches: false,
    ),
    _CareerOption(
      path: CareerPath.medicine,
      title: 'Medicine',
      subtitle: '',
      emoji: '🏥',
      gradientColors: [Color(0xFFFCE7F3), Color(0xFFFBCFE8)],
      hasBranches: false,
    ),
    _CareerOption(
      path: CareerPath.appDev,
      title: 'App Dev',
      subtitle: '',
      emoji: '📱',
      gradientColors: [Color(0xFFFEF3C7), Color(0xFFFDE68A)],
      hasBranches: false,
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
              _ProgressDots(currentStep: 2),
              const SizedBox(height: 16),

              // ── Header Row ──────────────────────────────────────────────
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
                          'Choose Career Path',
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

              // ── Scrollable Content ─────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: Column(
                    children: [
                      // Full-width cards
                      ...List.generate(_fullWidthPaths.length, (i) {
                        final opt = _fullWidthPaths[i];
                        return FadeInUp(
                          delay: Duration(milliseconds: i * 70),
                          child: _FullWidthCareerCard(
                            option: opt,
                            isSelected: _selectedPath == opt.path,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              setState(() => _selectedPath = opt.path);
                            },
                          ),
                        );
                      }),

                      const SizedBox(height: 4),

                      // 2-column grid
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.2,
                        children: _gridPaths.map((opt) {
                          return FadeInUp(
                            child: _GridCareerCard(
                              option: opt,
                              isSelected: _selectedPath == opt.path,
                              onTap: () {
                                HapticFeedback.lightImpact();
                                setState(() => _selectedPath = opt.path);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Continue Button ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _selectedPath != null ? 1.0 : 0.4,
                  child: _ContinueButton(
                    label: _selectedPath == CareerPath.engineering
                        ? 'Select Branch →'
                        : 'Continue →',
                    enabled: _selectedPath != null,
                    onTap: _selectedPath != null ? _onContinue : null,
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
    ref.read(onboardingProvider.notifier).setCareerPath(_selectedPath!);
    if (_selectedPath == CareerPath.engineering) {
      context.push('/onboarding/branch');
    } else {
      _completeOnboarding();
    }
  }

  Future<void> _completeOnboarding() async {
    final user = ref.read(firebaseAuthProvider).value;
    if (user != null) {
      await ref.read(onboardingProvider.notifier).saveToFirestore(user.uid);
    }
    if (mounted) context.go('/home');
  }
}

// ── Card Widgets ──────────────────────────────────────────────────────────────

class _FullWidthCareerCard extends StatefulWidget {
  final _CareerOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _FullWidthCareerCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_FullWidthCareerCard> createState() => _FullWidthCareerCardState();
}

class _FullWidthCareerCardState extends State<_FullWidthCareerCard>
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.option.title,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (widget.option.subtitle.isNotEmpty)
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
              Icon(
                widget.option.hasBranches
                    ? Icons.account_tree_outlined
                    : Icons.chevron_right_rounded,
                color: widget.isSelected
                    ? AppColors.primary
                    : AppColors.textMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GridCareerCard extends StatefulWidget {
  final _CareerOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _GridCareerCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_GridCareerCard> createState() => _GridCareerCardState();
}

class _GridCareerCardState extends State<_GridCareerCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.95)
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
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
                    style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(height: 10),
              Text(
                widget.option.title,
                style: const TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Back Button ───────────────────────────────────────────────────────────────

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: AppShadows.sm,
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

// ── Data ──────────────────────────────────────────────────────────────────────

class _CareerOption {
  final CareerPath path;
  final String title;
  final String subtitle;
  final String emoji;
  final List<Color> gradientColors;
  final bool hasBranches;

  const _CareerOption({
    required this.path,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.gradientColors,
    required this.hasBranches,
  });
}
