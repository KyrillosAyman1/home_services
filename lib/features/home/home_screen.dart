import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../../core/widgets/section_title.dart';
import '../../core/widgets/testimonial_card.dart';
import '../../data/dummy_data.dart';
import 'widgets/hero_banner.dart';
import 'widgets/home_top_bar.dart';
import 'widgets/promo_card.dart';
import 'widgets/service_category_card.dart';
import 'widgets/stats_bar.dart';
import 'widgets/trust_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.palette,
    required this.isDark,
    required this.onToggleTheme,
    required this.onOpenListing,
    required this.onNavTap,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenListing;
  final ValueChanged<int> onNavTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _promoClaimed = false;

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = widget.palette;

    return Scaffold(
      backgroundColor: palette.surface,
      body: Responsive.maxWidth(
        child: Stack(
          children: <Widget>[
            Positioned(
              top: -50,
              left: 40,
              right: 40,
              child: IgnorePointer(
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: <Color>[
                        AppColors.alpha(
                            AppColors.primary, palette.isDark ? 0.16 : 0.09),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(
                    bottom: AppDimensions.bottomNavHeight + AppSpacing.xxl),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    HomeTopBar(
                      palette: palette,
                      isDark: widget.isDark,
                      onToggleTheme: widget.onToggleTheme,
                    ),
                    HeroBanner(
                      palette: palette,
                      onBook: widget.onOpenListing,
                      onExplore: widget.onOpenListing,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    StatsBar(palette: palette, stats: DummyData.stats),
                    const SizedBox(height: AppSpacing.xxl),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: Responsive.horizontalPadding(context)),
                      child: SectionTitle(
                        palette: palette,
                        title: 'الخدمات الأكثر طلبًا',
                        subtitle: 'اختار الخدمة المناسبة لمنزلك',
                        action: 'الكل',
                        onAction: widget.onOpenListing,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      height: 172,
                      child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                            horizontal: Responsive.horizontalPadding(context)),
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: DummyData.categories.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: AppSpacing.md),
                        itemBuilder: (BuildContext context, int index) {
                          return ServiceCategoryCard(
                            category: DummyData.categories[index],
                            palette: palette,
                            onTap: widget.onOpenListing,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    PromoCard(
                      palette: palette,
                      claimed: _promoClaimed,
                      onClaim: () => setState(() => _promoClaimed = true),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: Responsive.horizontalPadding(context)),
                      child: SectionTitle(
                        palette: palette,
                        title: 'ماذا يقول عملاؤنا',
                        subtitle: 'ثقة آلاف العملاء السعداء',
                        action: 'الكل',
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      height: 178,
                      child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                            horizontal: Responsive.horizontalPadding(context)),
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: DummyData.homeTestimonials.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: AppSpacing.md),
                        itemBuilder: (BuildContext context, int index) {
                          return TestimonialCard(
                            item: DummyData.homeTestimonials[index],
                            palette: palette,
                            width: 272,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    TrustGrid(palette: palette),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AppBottomNavBar(
                  palette: palette, activeIndex: 0, onTap: widget.onNavTap),
            ),
          ],
        ),
      ),
    );
  }
}
