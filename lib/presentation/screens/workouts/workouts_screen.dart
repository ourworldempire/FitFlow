import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../../domain/entities/exercise.dart';
import '../../providers/ai_trainer_provider.dart';
import '../../providers/app_providers.dart';

class WorkoutsScreen extends ConsumerStatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  ConsumerState<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends ConsumerState<WorkoutsScreen> {
  String _query = '';
  String _selectedCategory = 'All';
  bool _showSearch = false;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Exercise> _filter(List<Exercise> all) {
    return all.where((e) {
      final matchCat = _selectedCategory == 'All' ||
          e.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchQ = _query.isEmpty ||
          e.name.toLowerCase().contains(_query.toLowerCase());
      return matchCat && matchQ;
    }).toList();
  }

  List<String> _categories(List<Exercise> all) {
    final cats = all.map((e) => e.category).toSet().toList()..sort();
    return ['All', ...cats];
  }

  @override
  Widget build(BuildContext context) {
    final exercisesAsync = ref.watch(exercisesProvider);
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: _showSearch
            ? TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search exercises…',
                  hintStyle: TextStyle(color: AppColors.textDarkSecondary),
                  border: InputBorder.none,
                ),
                onChanged: (v) => setState(() => _query = v),
              )
            : const Text('Workouts'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
        actions: [
          IconButton(
            icon: Icon(_showSearch ? Icons.close_rounded : Icons.search_rounded),
            onPressed: () => setState(() {
              _showSearch = !_showSearch;
              if (!_showSearch) {
                _query = '';
                _searchController.clear();
              }
            }),
          ),
        ],
      ),
      body: exercisesAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, _) => Center(
            child: Text('Failed to load exercises',
                style: TextStyle(color: AppColors.coral))),
        data: (exercises) {
          final cats = _categories(exercises);
          final filtered = _filter(exercises);
          return Column(
            children: [
              SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: cats.length,
                  itemBuilder: (_, i) => _CategoryChip(
                    label: cats[i],
                    selected: cats[i] == _selectedCategory,
                    onTap: () =>
                        setState(() => _selectedCategory = cats[i]),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Text('No exercises found',
                            style: TextStyle(
                                fontFamily: AppFonts.body,
                                color: AppColors.textDarkSecondary)))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final ex = filtered[i];
                          final isFav = favorites.contains(ex.id);
                          return _ExerciseTile(
                            exercise: ex,
                            isFavorite: isFav,
                            onFavorite: () => ref
                                .read(favoritesProvider.notifier)
                                .toggle(ex.id),
                            onTap: () => context.go(AppRoutes.aiTrainer),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8, top: 6, bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.cardDark,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppFonts.body,
              fontSize: 13,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? Colors.white : AppColors.textDarkSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ExerciseTile extends ConsumerWidget {
  final Exercise exercise;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;
  const _ExerciseTile({
    required this.exercise,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  IconData get _icon {
    switch (exercise.category.toLowerCase()) {
      case 'yoga':
        return Icons.self_improvement_rounded;
      case 'pilates':
        return Icons.accessibility_new_rounded;
      case 'running':
        return Icons.directions_run_rounded;
      default:
        return Icons.fitness_center_rounded;
    }
  }

  Color get _difficultyColor {
    switch (exercise.difficulty.toLowerCase()) {
      case 'intermediate':
        return AppColors.amber;
      case 'advanced':
        return AppColors.coral;
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streakAsync = ref.watch(_formStreakProvider(exercise.id));

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(_icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(exercise.name,
                            style: const TextStyle(
                                fontFamily: AppFonts.body,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: Colors.white)),
                      ),
                      streakAsync.when(
                        data: (streak) => streak > 0
                            ? _StreakBadge(streak: streak)
                            : const SizedBox.shrink(),
                        loading: () => const SizedBox.shrink(),
                        error: (err, st) => const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        '${exercise.category[0].toUpperCase()}${exercise.category.substring(1)}',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontSize: 12,
                            color: AppColors.textDarkSecondary),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        width: 3,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.textDarkSecondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${exercise.difficulty[0].toUpperCase()}${exercise.difficulty.substring(1)}',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontSize: 12,
                            color: _difficultyColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onFavorite,
              child: Icon(
                isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: isFavorite ? AppColors.coral : AppColors.textDarkSecondary,
                size: 22,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.play_circle_rounded,
                color: AppColors.primary, size: 32),
          ],
        ),
      ),
    );
  }
}

final _formStreakProvider =
    FutureProvider.family<int, String>((ref, exerciseId) {
  final repo = ref.read(sessionRepositoryProvider);
  return repo.formStreak(exerciseId);
});

class _StreakBadge extends StatelessWidget {
  final int streak;
  const _StreakBadge({required this.streak});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.amber.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.local_fire_department_rounded,
              color: AppColors.amber, size: 12),
          const SizedBox(width: 3),
          Text('$streak',
              style: const TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.amber)),
        ],
      ),
    );
  }
}
