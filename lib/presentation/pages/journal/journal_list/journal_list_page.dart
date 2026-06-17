import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../presentation/theme/app_colors.dart';
import '../../../presentation/theme/app_spacing.dart';
import '../../../presentation/theme/app_text_styles.dart';

class JournalListPage extends ConsumerWidget {
  const JournalListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Baking Journal', style: AppTextStyles.heading3),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {
              // TODO: Add journal entry
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenPaddingHorizontal,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stats Row
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      '87',
                      'Total Entries',
                      Icons.notes,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: _buildStatCard(
                      '4.2',
                      'Rata-rata Rating',
                      Icons.star,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xxl),

              // Search & Filter
              TextField(
                decoration: InputDecoration(
                  hintText: 'Cari jurnal...',
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Journal Entries
              Text(
                'Entri Terbaru',
                style: AppTextStyles.subtitle1,
              ),
              const SizedBox(height: AppSpacing.lg),
              ..._buildJournalEntries(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildJournalEntries() {
    return [
      _buildJournalCard(
        title: 'Sourdough Dasar',
        date: '2 hari yang lalu',
        rating: 4.5,
        notes: 'Bulk fermentation 4.5 jam, cold proof 12 jam, hasil bagus dengan crumb open',
        temperature: 28.0,
      ),
      const SizedBox(height: AppSpacing.lg),
      _buildJournalCard(
        title: 'Japanese Milk Bread',
        date: '5 hari yang lalu',
        rating: 4.0,
        notes: 'First time baking milk bread, hasilnya lembut dan enak!',
        temperature: 26.5,
      ),
      const SizedBox(height: AppSpacing.lg),
      _buildJournalCard(
        title: 'Sourdough Whole Wheat',
        date: '1 minggu yang lalu',
        rating: 4.2,
        notes: 'Mix whole wheat 30%, crumb sedikit lebih padat tapi tetap bagus',
        temperature: 27.0,
      ),
    ];
  }

  Widget _buildStatCard(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor,
            blurRadius: AppSpacing.elevationSm,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: AppColors.primary),
          const SizedBox(height: AppSpacing.md),
          Text(
            value,
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildJournalCard({
    required String title,
    required String date,
    required double rating,
    required String notes,
    required double temperature,
  }) {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to journal detail
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor,
              blurRadius: AppSpacing.elevationMd,
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppSpacing.radiusLg),
                bottomLeft: Radius.circular(AppSpacing.radiusLg),
              ),
              child: Container(
                width: 100,
                height: 100,
                color: AppColors.accent,
                child: const Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: AppColors.textTertiary,
                ),
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.labelMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      date,
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (index) => Icon(
                            index < rating.floor() ||
                                    (index == rating.floor() && rating % 1 > 0.5)
                                ? Icons.star
                                : Icons.star_outline,
                            size: 14,
                            color: AppColors.secondary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Text(
                          '$rating',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.secondary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Icon(
                          Icons.thermostat,
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          '${temperature.toStringAsFixed(1)}°C',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
