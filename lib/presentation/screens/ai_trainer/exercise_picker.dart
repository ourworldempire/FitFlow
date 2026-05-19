import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../domain/entities/exercise.dart';
import '../../providers/ai_trainer_provider.dart';

class ExercisePicker extends ConsumerWidget {
  final void Function(Exercise) onSelected;

  const ExercisePicker({super.key, required this.onSelected});

  static Future<void> show(BuildContext context, WidgetRef ref,
      void Function(Exercise) onSelected) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => ExercisePicker(onSelected: onSelected),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercisesAsync = ref.watch(exercisesProvider);

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: AppColors.bgDark,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textDarkSecondary.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Choose an exercise',
              style: TextStyle(
                fontFamily: AppFonts.heading,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Aria will coach your form in real time.',
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 14,
                  color: AppColors.textDarkSecondary),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: exercisesAsync.when(
              loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
              error: (e, _) => Center(
                  child: Text('Error loading exercises',
                      style: TextStyle(color: AppColors.coral))),
              data: (exercises) => ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: exercises.length,
                separatorBuilder: (ctx, i) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final ex = exercises[i];
                  return _ExerciseTile(
                    exercise: ex,
                    onTap: () {
                      Navigator.pop(context);
                      onSelected(ex);
                    },
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  final Exercise exercise;
  final VoidCallback onTap;

  const _ExerciseTile({required this.exercise, required this.onTap});

  static const Set<String> _kYogaCatchAlls = {
    'backbend', 'inversion', 'twisted_pose', 'rest_pose', 'seated_fold',
  };

  bool get _isYogaCatchAll => _kYogaCatchAlls.contains(exercise.id);

  IconData get _icon {
    if (exercise.category == 'yoga') { return Icons.self_improvement_rounded; }
    return Icons.fitness_center_rounded;
  }

  Color get _color {
    if (exercise.category == 'yoga') { return AppColors.accent; }
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                color: _color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(_icon, color: _color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(exercise.name,
                          style: const TextStyle(
                              fontFamily: AppFonts.body,
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Colors.white)),
                      if (_isYogaCatchAll) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.amber.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text('Rule-based',
                              style: TextStyle(
                                  fontFamily: AppFonts.body,
                                  fontSize: 10,
                                  color: AppColors.amber)),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${exercise.category[0].toUpperCase()}${exercise.category.substring(1)} · ${exercise.difficulty}',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 12,
                        color: AppColors.textDarkSecondary),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded,
                color: AppColors.textDarkSecondary, size: 16),
          ],
        ),
      ),
    );
  }
}
