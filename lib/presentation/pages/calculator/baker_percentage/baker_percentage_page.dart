import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../presentation/theme/app_colors.dart';
import '../../../presentation/theme/app_spacing.dart';
import '../../../presentation/theme/app_text_styles.dart';

class BakerPercentagePage extends ConsumerStatefulWidget {
  const BakerPercentagePage({Key? key}) : super(key: key);

  @override
  ConsumerState<BakerPercentagePage> createState() => _BakerPercentagePageState();
}

class _BakerPercentagePageState extends ConsumerState<BakerPercentagePage> {
  late TextEditingController _flourController;
  late TextEditingController _hydrationController;
  late TextEditingController _saltController;
  late TextEditingController _starterController;

  double _waterWeight = 0;
  double _saltWeight = 0;
  double _starterWeight = 0;
  double _totalWeight = 0;

  @override
  void initState() {
    super.initState();
    _flourController = TextEditingController();
    _hydrationController = TextEditingController(text: '75');
    _saltController = TextEditingController(text: '2');
    _starterController = TextEditingController(text: '20');
  }

  @override
  void dispose() {
    _flourController.dispose();
    _hydrationController.dispose();
    _saltController.dispose();
    _starterController.dispose();
    super.dispose();
  }

  void _calculate() {
    final flour = double.tryParse(_flourController.text) ?? 0;
    final hydration = double.tryParse(_hydrationController.text) ?? 0;
    final salt = double.tryParse(_saltController.text) ?? 0;
    final starter = double.tryParse(_starterController.text) ?? 0;

    setState(() {
      _waterWeight = flour * (hydration / 100);
      _saltWeight = flour * (salt / 100);
      _starterWeight = flour * (starter / 100);
      _totalWeight = flour + _waterWeight + _saltWeight + _starterWeight;
    });
  }

  void _reset() {
    _flourController.clear();
    _hydrationController.text = '75';
    _saltController.text = '2';
    _starterController.text = '20';
    setState(() {
      _waterWeight = 0;
      _saltWeight = 0;
      _starterWeight = 0;
      _totalWeight = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Kalkulator Baker\'s %', style: AppTextStyles.heading3),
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
              // Flour Input
              Text('Berat Tepung (g)', style: AppTextStyles.labelMedium),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _flourController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '500',
                  prefixIcon: const Icon(Icons.format_list_numbered),
                  onChanged: (_) => _calculate(),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Hydration Input
              Text('Hidration (%)', style: AppTextStyles.labelMedium),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _hydrationController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '75',
                  prefixIcon: const Icon(Icons.water_drop_outlined),
                  onChanged: (_) => _calculate(),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Salt Input
              Text('Garam (%)', style: AppTextStyles.labelMedium),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _saltController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '2',
                  onChanged: (_) => _calculate(),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Starter Input
              Text('Starter (%)', style: AppTextStyles.labelMedium),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _starterController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '20',
                  onChanged: (_) => _calculate(),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),

              // Results
              if (_totalWeight > 0) ...[
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hasil Kalkulasi',
                        style: AppTextStyles.subtitle2,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _buildResultRow(
                        'Tepung',
                        '${double.parse(_flourController.text).toStringAsFixed(1)} g',
                      ),
                      _buildResultRow(
                        'Air',
                        '${_waterWeight.toStringAsFixed(1)} g',
                      ),
                      _buildResultRow(
                        'Garam',
                        '${_saltWeight.toStringAsFixed(1)} g',
                      ),
                      _buildResultRow(
                        'Starter',
                        '${_starterWeight.toStringAsFixed(1)} g',
                      ),
                      const Divider(color: AppColors.border, height: AppSpacing.xl),
                      _buildResultRow(
                        'Total',
                        '${_totalWeight.toStringAsFixed(1)} g',
                        isBold: true,
                      ),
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

  Widget _buildResultRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold ? AppTextStyles.labelMedium : AppTextStyles.bodyMedium,
          ),
          Text(
            value,
            style: isBold ? AppTextStyles.labelMedium : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}
