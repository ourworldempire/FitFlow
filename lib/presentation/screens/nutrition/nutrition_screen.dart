import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../../data/models/nutrition_log_model.dart';
import '../../providers/app_providers.dart';

const double _calorieGoal = 1900;
const double _waterGoalMl = 2500;

class NutritionScreen extends ConsumerWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final log = ref.watch(todayNutritionProvider);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Nutrition'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () => _showAddMealSheet(context, ref),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CalorieRing(log: log),
            const SizedBox(height: 24),
            _MacroRow(log: log),
            const SizedBox(height: 24),
            _WaterTracker(log: log, ref: ref),
            const SizedBox(height: 24),
            Text("Today's Meals",
                style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            const SizedBox(height: 16),
            if (log == null || log.meals.isEmpty)
              _EmptyMeals()
            else
              ...log.meals.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _MealCard(meal: m),
                  )),
          ],
        ),
      ),
    );
  }

  void _showAddMealSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardDark,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _AddMealSheet(
        onAdd: (meal) {
          ref.read(todayNutritionProvider.notifier).addMeal(meal);
          Navigator.pop(ctx);
        },
      ),
    );
  }
}

// ── Calorie Ring ──────────────────────────────────────────────────────────────

class _CalorieRing extends StatelessWidget {
  final NutritionLogModel? log;
  const _CalorieRing({required this.log});

  @override
  Widget build(BuildContext context) {
    final consumed = log?.totalCalories ?? 0;
    final progress = (consumed / _calorieGoal).clamp(0.0, 1.0);
    final remaining = (_calorieGoal - consumed).clamp(0.0, _calorieGoal);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: AppColors.surfaceDark,
                  color: AppColors.amber,
                ),
                Text('${(progress * 100).round()}%',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${consumed.round()} / ${_calorieGoal.round()} kcal',
                style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
              const SizedBox(height: 4),
              Text('${remaining.round()} kcal remaining',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 13,
                      color: AppColors.textDarkSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Macro Row ─────────────────────────────────────────────────────────────────

class _MacroRow extends StatelessWidget {
  final NutritionLogModel? log;
  const _MacroRow({required this.log});

  @override
  Widget build(BuildContext context) {
    final p = log?.macros.protein ?? 0;
    final c = log?.macros.carbs ?? 0;
    final f = log?.macros.fat ?? 0;
    return Row(
      children: [
        _MacroTile(label: 'Protein', value: '${p.round()}g', color: AppColors.primary),
        const SizedBox(width: 12),
        _MacroTile(label: 'Carbs', value: '${c.round()}g', color: AppColors.amber),
        const SizedBox(width: 12),
        _MacroTile(label: 'Fat', value: '${f.round()}g', color: AppColors.coral),
      ],
    );
  }
}

class _MacroTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MacroTile({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
            color: AppColors.cardDark, borderRadius: BorderRadius.circular(14)),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: color)),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 12,
                    color: AppColors.textDarkSecondary)),
          ],
        ),
      ),
    );
  }
}

// ── Water Tracker ─────────────────────────────────────────────────────────────

class _WaterTracker extends StatelessWidget {
  final NutritionLogModel? log;
  final WidgetRef ref;
  const _WaterTracker({required this.log, required this.ref});

  @override
  Widget build(BuildContext context) {
    final ml = log?.waterMl ?? 0;
    final liters = ml / 1000.0;
    final goalL = _waterGoalMl / 1000.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          const Icon(Icons.water_drop_rounded, color: Colors.lightBlue, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Water',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
                const SizedBox(height: 4),
                Text('${liters.toStringAsFixed(1)}L / ${goalL.toStringAsFixed(1)}L',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 13,
                        color: AppColors.textDarkSecondary)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_rounded,
                color: Colors.lightBlue, size: 32),
            onPressed: () =>
                ref.read(todayNutritionProvider.notifier).logWater(250),
          ),
        ],
      ),
    );
  }
}

// ── Meal Card ─────────────────────────────────────────────────────────────────

class _MealCard extends StatelessWidget {
  final MealEntryModel meal;
  const _MealCard({required this.meal});

  String _timeLabel() {
    final h = meal.time.hour;
    final m = meal.time.minute.toString().padLeft(2, '0');
    final period = h >= 12 ? 'PM' : 'AM';
    final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    return '$hour:$m $period';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          const Icon(Icons.restaurant_rounded, color: AppColors.amber, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.name,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
                Text(_timeLabel(),
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 12,
                        color: AppColors.textDarkSecondary)),
              ],
            ),
          ),
          Text('${meal.calories.round()} kcal',
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontWeight: FontWeight.w500,
                  color: AppColors.amber)),
        ],
      ),
    );
  }
}

// ── Empty State ───────────────────────────────────────────────────────────────

class _EmptyMeals extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Icon(Icons.restaurant_menu_rounded,
              color: AppColors.textDarkSecondary.withValues(alpha: 0.4), size: 48),
          const SizedBox(height: 16),
          Text('No meals logged',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDarkSecondary)),
          const SizedBox(height: 8),
          Text('Tap + to log your first meal today.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 13,
                  color: AppColors.textDarkSecondary)),
        ],
      ),
    );
  }
}

// ── Add Meal Sheet ────────────────────────────────────────────────────────────

class _AddMealSheet extends StatefulWidget {
  final void Function(MealEntryModel) onAdd;
  const _AddMealSheet({required this.onAdd});

  @override
  State<_AddMealSheet> createState() => _AddMealSheetState();
}

class _AddMealSheetState extends State<_AddMealSheet> {
  final _nameCtrl = TextEditingController();
  final _calCtrl = TextEditingController();
  final _proteinCtrl = TextEditingController();
  final _carbsCtrl = TextEditingController();
  final _fatCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _calCtrl.dispose();
    _proteinCtrl.dispose();
    _carbsCtrl.dispose();
    _fatCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) { return; }
    final macros = MacroSplitModel()
      ..protein = double.tryParse(_proteinCtrl.text) ?? 0
      ..carbs = double.tryParse(_carbsCtrl.text) ?? 0
      ..fat = double.tryParse(_fatCtrl.text) ?? 0;
    final meal = MealEntryModel()
      ..name = _nameCtrl.text.trim()
      ..calories = double.tryParse(_calCtrl.text) ?? 0
      ..macros = macros
      ..time = DateTime.now();
    widget.onAdd(meal);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.textDarkSecondary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 20),
            Text('Log Meal',
                style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            const SizedBox(height: 20),
            _Field(controller: _nameCtrl, label: 'Meal name', required: true),
            const SizedBox(height: 12),
            _Field(
                controller: _calCtrl,
                label: 'Calories (kcal)',
                numeric: true,
                required: true),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                    child: _Field(
                        controller: _proteinCtrl, label: 'Protein (g)', numeric: true)),
                const SizedBox(width: 10),
                Expanded(
                    child: _Field(
                        controller: _carbsCtrl, label: 'Carbs (g)', numeric: true)),
                const SizedBox(width: 10),
                Expanded(
                    child: _Field(
                        controller: _fatCtrl, label: 'Fat (g)', numeric: true)),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: Text('Add Meal',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool numeric;
  final bool required;
  const _Field({
    required this.controller,
    required this.label,
    this.numeric = false,
    this.required = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: numeric ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white, fontFamily: AppFonts.body),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
            fontFamily: AppFonts.body,
            color: AppColors.textDarkSecondary,
            fontSize: 13),
        filled: true,
        fillColor: AppColors.bgDark,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      validator: required
          ? (v) => (v == null || v.trim().isEmpty) ? 'Required' : null
          : null,
    );
  }
}
