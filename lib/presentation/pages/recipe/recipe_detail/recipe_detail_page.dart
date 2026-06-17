import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../presentation/theme/app_colors.dart';
import '../../../presentation/theme/app_spacing.dart';
import '../../../presentation/theme/app_text_styles.dart';

class RecipeDetailPage extends ConsumerStatefulWidget {
  final String recipeId;

  const RecipeDetailPage({
    Key? key,
    required this.recipeId,
  }) : super(key: key);

  @override
  ConsumerState<RecipeDetailPage> createState() => _RecipeDetailPageState();
}

class _RecipeDetailPageState extends ConsumerState<RecipeDetailPage> {
  bool _isLiked = false;
  bool _isBookmarked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar dengan Cover
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.background,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.accent,
                child: const Icon(
                  Icons.image_outlined,
                  size: 80,
                  color: AppColors.textTertiary,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isLiked ? Icons.favorite : Icons.favorite_outline,
                  color: _isLiked ? AppColors.error : null,
                ),
                onPressed: () {
                  setState(() => _isLiked = !_isLiked);
                },
              ),
              IconButton(
                icon: Icon(
                  _isBookmarked ? Icons.bookmark : Icons.bookmark_outline,
                  color: _isBookmarked ? AppColors.primary : null,
                ),
                onPressed: () {
                  setState(() => _isBookmarked = !_isBookmarked);
                },
              ),
              IconButton(
                icon: const Icon(Icons.share_outlined),
                onPressed: () {
                  // TODO: Share recipe
                },
              ),
            ],
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPaddingHorizontal,
                vertical: AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Stats
                  Text(
                    'Sourdough Dasar',
                    style: AppTextStyles.heading2,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Text(
                          'Mudah',
                          style: AppTextStyles.labelSmall,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.water_drop_outlined,
                              size: 14,
                              color: AppColors.secondary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              '75%',
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Author Info
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.accent,
                        child: const Icon(Icons.person, color: AppColors.textSecondary),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Sabre Workshop',
                              style: AppTextStyles.labelMedium,
                            ),
                            Text(
                              '245 followers',
                              style: AppTextStyles.caption,
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // TODO: Follow user
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.lg,
                          ),
                          backgroundColor: AppColors.primary,
                        ),
                        child: Text(
                          'Ikuti',
                          style: AppTextStyles.buttonSmallText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Description
                  Text(
                    'Tentang Resep',
                    style: AppTextStyles.subtitle1,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Resep sourdough klasik yang sempurna untuk pemula. Dengan hydration 75%, hasil crumb yang terbuka dengan crust yang renyah.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Ingredients
                  Text(
                    'Bahan-bahan',
                    style: AppTextStyles.subtitle1,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ..._buildIngredientsList([
                    '500g tepung bread',
                    '375g air',
                    '100g starter aktif',
                    '10g garam',
                  ]),
                  const SizedBox(height: AppSpacing.xxl),

                  // Steps
                  Text(
                    'Langkah-langkah',
                    style: AppTextStyles.subtitle1,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ..._buildStepsList([
                    'Mix flour dan water, rest 30 menit (autolyse)',
                    'Tambahkan starter dan garam, mix hingga rata',
                    'Bulk fermentation 4-5 jam dengan stretch & fold setiap 30 menit',
                    'Shape dan final proof 2-4 jam atau overnight di fridge',
                    'Bake di dutch oven 450°F selama 45 menit (covered) + 20 menit (uncovered)',
                  ]),
                  const SizedBox(height: AppSpacing.xxl),

                  // Video
                  Text(
                    'Video Panduan',
                    style: AppTextStyles.subtitle1,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.play_circle_outline,
                        size: 60,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard('❤️', '234', 'Likes'),
                      _buildStatCard('💬', '34', 'Komentar'),
                      _buildStatCard('📌', '156', 'Bookmark'),
                      _buildStatCard('👁️', '1.2K', 'Views'),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          left: AppSpacing.screenPaddingHorizontal,
          right: AppSpacing.screenPaddingHorizontal,
          bottom: MediaQuery.of(context).padding.bottom + AppSpacing.lg,
          top: AppSpacing.lg,
        ),
        child: ElevatedButton(
          onPressed: () {
            // TODO: Start baking
          },
          child: Text(
            'Mulai Membuat',
            style: AppTextStyles.buttonText,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildIngredientsList(List<String> ingredients) {
    return ingredients.map((ingredient) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.2),
              ),
              child: const Icon(
                Icons.check,
                size: 14,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Text(
                ingredient,
                style: AppTextStyles.bodyMedium,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  List<Widget> _buildStepsList(List<String> steps) {
    return steps.asMap().entries.map((entry) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${entry.key + 1}',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(
                  entry.value,
                  style: AppTextStyles.bodyMedium,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildStatCard(String icon, String count, String label) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: AppSpacing.xs),
        Text(count, style: AppTextStyles.labelMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}
