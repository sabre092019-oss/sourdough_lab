import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../presentation/theme/app_colors.dart';
import '../../../presentation/theme/app_spacing.dart';
import '../../../presentation/theme/app_text_styles.dart';

class HydrationPage extends ConsumerStatefulWidget {
  const HydrationPage({Key? key}) : super(key: key);

  @override
  ConsumerState<HydrationPage> createState() => _HydrationPageState();
}

class _HydrationPageState extends ConsumerState<HydrationPage> {
  late TextEditingController _flourController;
  late TextEditingController _waterController;

  double _hydration = 0;

  @override
  void initState() {
    super.initState();
    _flourController = TextEditingController();
    _waterController = TextEditingController();
  }

  @override
  void dispose() {
    _flourController.dispose();
    _waterController.dispose();
    super.dispose();
  }

  void _calculate() {
    final flour = double.tryParse(_flourController.text) ?? 0;
    final water = double.tryParse(_waterController.text) ?? 0;

    if (flour > 0) {
      setState(() {
        _hydration = (water / flour) * 100;
      });
    }
  }

  void _reset() {
    _flourController.clear();
    _waterController.clear();
    setState(() => _hydration = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Kalkulator Hidration', style: AppTextStyles.heading3),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPaddingHorizontal,
            vertical: AppSpacing.screenPaddingVertical,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hitung tingkat hidration adonan Anda',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),

              // Flour Input
              Text('Berat Tepung (g)', style: AppTextStyles.labelMedium),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _flourController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '500',
                  prefixIcon: const Icon(Icons.grain),
                  onChanged: (_) => _calculate(),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Water Input
              Text('Berat Air (g)', style: AppTextStyles.labelMedium),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _waterController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '375',
                  prefixIcon: const Icon(Icons.water_drop_outlined),
                  onChanged: (_) => _calculate(),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // Result
              if (_hydration > 0) ...[
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.1),
                    border: Border.all(color: AppColors.secondary),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Tingkat Hidration',
                        style: AppTextStyles.labelMedium,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        '${_hydration.toStringAsFixed(1)}%',
                        style: AppTextStyles.heading1.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _buildHydrationInfo(),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
              ],

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      child: Text('Reset', style: AppTextStyles.buttonText),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _calculate,
                      child: Text('Hitung', style: AppTextStyles.buttonText),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHydrationInfo() {
    String level = '';
    String description = '';

    if (_hydration < 60) {
      level = 'Sangat Kering';
      description = 'Adonan akan lebih padat dan keras';
    } else if (_hydration < 75) {
      level = 'Standard';
      description = 'Hidration ideal untuk pemula';
    } else if (_hydration < 85) {
      level = 'Tinggi';
      description = 'Adonan lebih lembut dan sticky';
    } else {
      level = 'Sangat Tinggi';
      description = 'Memerlukan teknik handling yang baik';
    }

    return Column(
      children: [
        Text(
          level,
          style: AppTextStyles.subtitle2.copyWith(
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          description,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
