import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: userAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (user) => Stack(
          children: [
            CustomScrollView(
              slivers: [
                // ── Gradient Header ──────────────────────────────────────
                SliverToBoxAdapter(
                  child: _DashboardHeader(
                    name: user?.displayName ?? 'Student',
                    careerPath: user?.careerPathLabel ?? 'Career',
                    initials: user?.initials ?? 'S',
                  ),
                ),

                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // AI Suggestion card
                      _AiSuggestionCard(
                        careerPath: user?.careerPathLabel ?? 'your career',
                      ),
                      const SizedBox(height: 24),

                      // Roadmap section
                      _SectionHeader(title: 'Your Roadmap', onSeeAll: () {}),
                      const SizedBox(height: 14),

                      _MilestoneCard(
                        title: 'Foundation',
                        status: MilestoneStatus.completed,
                        timeLabel: 'Completed',
                        icon: '✅',
                        tasks: const [
                          _TaskItem('Intro to Design Thinking', isDone: true),
                          _TaskItem('Communication Skills', isDone: true),
                        ],
                      ),
                      const SizedBox(height: 12),

                      _MilestoneCard(
                        title: 'Skill Building',
                        status: MilestoneStatus.inProgress,
                        timeLabel: '2 months left',
                        icon: '🔄',
                        tasks: [
                          _TaskItem(
                            '${user?.careerPathLabel ?? "Core"} Certificate (2/4)',
                            isDone: false,
                            progress: 0.5,
                          ),
                          const _TaskItem('SQL Basics', isDone: false, progress: 0.2),
                        ],
                      ),
                      const SizedBox(height: 12),

                      _MilestoneCard(
                        title: 'Experience',
                        status: MilestoneStatus.locked,
                        timeLabel: 'Upcoming',
                        icon: '🔒',
                        tasks: const [
                          _TaskItem('Find Internship', isDone: false),
                          _TaskItem('Build Portfolio Project', isDone: false),
                        ],
                      ),
                    ]),
                  ),
                ),
              ],
            ),

            // ── Floating AI Chat Button ──────────────────────────────────
            Positioned(
              right: 20,
              bottom: 100,
              child: GestureDetector(
                onTap: () => context.push('/chat'),
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    boxShadow: AppShadows.primaryShadow(0.4),
                  ),
                  alignment: Alignment.center,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('💬', style: TextStyle(fontSize: 18)),
                      SizedBox(width: 8),
                      Text(
                        'Ask AI Mentor',
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Dashboard Header ──────────────────────────────────────────────────────────

class _DashboardHeader extends StatelessWidget {
  final String name;
  final String careerPath;
  final String initials;

  const _DashboardHeader({
    required this.name,
    required this.careerPath,
    required this.initials,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final greeting = now.hour < 12
        ? 'Good morning'
        : now.hour < 17
            ? 'Good afternoon'
            : 'Good evening';
    final dateStr = DateFormat('EEEE, MMMM d').format(now);

    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 24,
        right: 24,
        bottom: 28,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$greeting, ${name.split(' ').first}! 👋',
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dateStr,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.2),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    width: 2.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: const TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white.withOpacity(0.25)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFCD34D),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    "68% aligned with $careerPath",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── AI Suggestion Card ────────────────────────────────────────────────────────

class _AiSuggestionCard extends StatelessWidget {
  final String careerPath;
  const _AiSuggestionCard({required this.careerPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: const Color(0xFFFED7AA), width: 1.5),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('✨', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              const Text(
                'AI RECOMMENDATION',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.secondary,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Based on your $careerPath goal, try attending a virtual tech panel this Thursday — perfect for networking!',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textPrimary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {},
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.secondary, Color(0xFFEA580C)],
                ),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              alignment: Alignment.center,
              child: const Text(
                '📅 Save to Calendar',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Milestone Card ────────────────────────────────────────────────────────────

enum MilestoneStatus { completed, inProgress, locked }

class _MilestoneCard extends StatelessWidget {
  final String title;
  final MilestoneStatus status;
  final String timeLabel;
  final String icon;
  final List<_TaskItem> tasks;

  const _MilestoneCard({
    required this.title,
    required this.status,
    required this.timeLabel,
    required this.icon,
    required this.tasks,
  });

  Color get _borderColor {
    switch (status) {
      case MilestoneStatus.completed:
        return AppColors.success;
      case MilestoneStatus.inProgress:
        return AppColors.primary;
      case MilestoneStatus.locked:
        return AppColors.border;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border(left: BorderSide(color: _borderColor, width: 4)),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(icon, style: const TextStyle(fontSize: 18)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      timeLabel,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              _StatusBadge(status: status),
            ],
          ),
          const SizedBox(height: 12),
          ...tasks.map((t) => _TaskRow(task: t)),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final MilestoneStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (status) {
      MilestoneStatus.completed => (
          'Done',
          AppColors.successLight,
          const Color(0xFF065F46)
        ),
      MilestoneStatus.inProgress => (
          'Active',
          AppColors.primaryLight,
          AppColors.primaryDark
        ),
      MilestoneStatus.locked => (
          'Locked',
          AppColors.borderLight,
          AppColors.textSecondary
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  final _TaskItem task;
  const _TaskRow({required this.task});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: task.isDone ? AppColors.success : Colors.white,
              border: Border.all(
                color: task.isDone ? AppColors.success : AppColors.border,
                width: 2,
              ),
            ),
            child: task.isDone
                ? const Icon(Icons.check, color: Colors.white, size: 10)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.name,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: task.isDone
                        ? AppColors.textSecondary
                        : AppColors.textPrimary,
                  ),
                ),
                if (task.progress != null) ...[
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: task.progress,
                      minHeight: 4,
                      backgroundColor: AppColors.borderLight,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskItem {
  final String name;
  final bool isDone;
  final double? progress;

  const _TaskItem(this.name, {required this.isDone, this.progress});
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const _SectionHeader({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        if (onSeeAll != null)
          GestureDetector(
            onTap: onSeeAll,
            child: const Text(
              'See all',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}
