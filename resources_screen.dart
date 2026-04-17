// lib/screens/resources_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';

class ResourcesScreen extends ConsumerStatefulWidget {
  const ResourcesScreen({super.key});

  @override
  ConsumerState<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends ConsumerState<ResourcesScreen> {
  String _activeCategory = 'All';
  final List<String> _categories = ['All', 'Courses', 'Articles', 'Videos', 'Tools'];

  final List<_Resource> _resources = [
    _Resource(emoji: '📗', title: 'Google UX Design Certificate', source: 'Coursera', time: '~10 hrs', type: 'Course', isTopPick: true),
    _Resource(emoji: '📄', title: 'PM Interview: Ultimate Guide', source: 'Medium', time: '15 min', type: 'Article'),
    _Resource(emoji: '🎬', title: 'SQL for Data Analysis', source: 'YouTube', time: '2 hrs', type: 'Video'),
    _Resource(emoji: '🔧', title: 'Figma Prototyping Basics', source: 'Figma', time: '4 hrs', type: 'Tool'),
  ];

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider).value;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16,
                left: 24, right: 24, bottom: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Resources 📚',
                      style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: AppColors.border),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20),
                        const SizedBox(width: 8),
                        const Expanded(child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search courses, articles...',
                            border: InputBorder.none,
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: TextStyle(fontSize: 14),
                        )),
                        Container(
                          width: 32, height: 32,
                          decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.tune_rounded, color: AppColors.primary, size: 16),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((cat) => GestureDetector(
                        onTap: () => setState(() => _activeCategory = cat),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: _activeCategory == cat ? AppColors.primary : Colors.white,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                            border: Border.all(
                              color: _activeCategory == cat ? AppColors.primary : AppColors.border,
                            ),
                          ),
                          child: Text(cat, style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600,
                            color: _activeCategory == cat ? Colors.white : AppColors.textSecondary,
                          )),
                        ),
                      )).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(children: [
                  Text('For your ${user?.careerPathLabel ?? "Career"} Goal',
                      style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(50)),
                    child: const Text('AI Picks', style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w700)),
                  ),
                ]),
                const SizedBox(height: 14),
                GridView.count(
                  crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
                  childAspectRatio: 0.85, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                  children: _resources.map((r) => _ResourceCard(resource: r)).toList(),
                ),
                const SizedBox(height: 24),
                const Text('Trending Among Students',
                    style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 14),
                _TrendingCard(emoji: '🐍', title: 'Python for Everybody', meta: 'Coursera · Free audit · 32 hrs', trend: '2,340 students enrolled this week'),
                const SizedBox(height: 10),
                _TrendingCard(emoji: '💡', title: 'How to Land Your First Internship', meta: 'LinkedIn Learning · 45 min read', trend: '890 saves this week'),
                const SizedBox(height: 10),
                _TrendingCard(emoji: '🎯', title: 'Cracking the PM Interview', meta: 'YouTube · 1.2M views', trend: 'Featured by 47 mentors'),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Resource {
  final String emoji, title, source, time, type;
  final bool isTopPick;
  const _Resource({required this.emoji, required this.title, required this.source, required this.time, required this.type, this.isTopPick = false});
}

class _ResourceCard extends StatelessWidget {
  final _Resource resource;
  const _ResourceCard({required this.resource});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.md),
            boxShadow: AppShadows.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(12)),
                alignment: Alignment.center,
                child: Text(resource.emoji, style: const TextStyle(fontSize: 22)),
              ),
              const SizedBox(height: 10),
              Text(resource.title, style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 13, fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text(resource.source, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              const Spacer(),
              Row(children: [
                const Icon(Icons.access_time_rounded, size: 12, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text(resource.time, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ]),
            ],
          ),
        ),
        if (resource.isTopPick)
          Positioned(
            top: -1, left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(50)),
              child: const Text('⭐ Top Pick', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w700)),
            ),
          ),
        Positioned(
          top: 8, right: 8,
          child: GestureDetector(
            onTap: () {},
            child: const Icon(Icons.bookmark_border_rounded, size: 18, color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final String emoji, title, meta, trend;
  const _TrendingCard({required this.emoji, required this.title, required this.meta, required this.trend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.md), boxShadow: AppShadows.sm,
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(12)),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 24)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 14, fontWeight: FontWeight.w700)),
              Text(meta, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 2),
              Text('📈 $trend', style: const TextStyle(fontSize: 11, color: AppColors.success, fontWeight: FontWeight.w600)),
            ],
          )),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROFILE SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);

    return userAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (user) => Scaffold(
        backgroundColor: AppColors.background,
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16,
                  left: 24, right: 24, bottom: 32,
                ),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 72, height: 72,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white.withOpacity(0.5), width: 3),
                          ),
                          alignment: Alignment.center,
                          child: Text(user?.initials ?? 'S', style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
                        ),
                        const SizedBox(height: 12),
                        Text(user?.displayName ?? 'Student', style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                        Text('${user?.careerPathLabel ?? "Career"} · ${user?.levelLabel ?? ""}', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.75))),
                      ],
                    ),
                    Positioned(
                      top: 0, right: 0,
                      child: Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                        child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  boxShadow: AppShadows.sm,
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      _StatItem(value: '${user?.tasksCompleted ?? 0}', label: 'Tasks Done'),
                      const VerticalDivider(width: 1, color: AppColors.borderLight),
                      _StatItem(value: '${user?.daysActive ?? 0}', label: 'Days Active'),
                      const VerticalDivider(width: 1, color: AppColors.borderLight),
                      _StatItem(value: '${user?.progressPercentage.toStringAsFixed(0)}%', label: 'Complete'),
                    ],
                  ),
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 100),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Progress card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(AppRadius.md), boxShadow: AppShadows.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Progress Overview', style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 15, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 16),
                        _ProgressRow(label: 'Skills', value: 0.6, color: AppColors.primary),
                        const SizedBox(height: 10),
                        _ProgressRow(label: 'Networking', value: 0.25, color: AppColors.secondary),
                        const SizedBox(height: 10),
                        _ProgressRow(label: 'Experience', value: 0.1, color: AppColors.success),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Settings
                  const Text('Settings', style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  _SettingItem(emoji: '🔔', label: 'Notifications', bg: AppColors.primaryLight),
                  _SettingItem(emoji: '🎯', label: 'Update Career Goal', bg: const Color(0xFFFFF7ED)),
                  _SettingItem(emoji: '📖', label: 'Learning Style', bg: const Color(0xFFF0FDF4)),
                  _SettingItem(emoji: '🌙', label: 'App Theme', bg: const Color(0xFFF5F3FF)),
                  _SettingItem(
                    emoji: '🚪',
                    label: 'Sign Out',
                    bg: const Color(0xFFFFF1F2),
                    onTap: () async {
                      await ref.read(authNotifierProvider.notifier).signOut();
                    },
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value, label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(children: [
          Text(value, style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primary)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _ProgressRow({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
            Text('${(value * 100).toInt()}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(value: value, minHeight: 6, backgroundColor: AppColors.borderLight, color: color),
        ),
      ],
    );
  }
}

class _SettingItem extends StatelessWidget {
  final String emoji, label;
  final Color bg;
  final VoidCallback? onTap;

  const _SettingItem({required this.emoji, required this.label, required this.bg, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: const BoxDecoration(color: Colors.white),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              child: Text(emoji, style: const TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 14),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 15, color: AppColors.textPrimary, fontWeight: FontWeight.w500))),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
