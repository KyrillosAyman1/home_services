import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/testimonial_card.dart';
import '../../data/dummy_data.dart';
import '../../models/listing_service.dart';
import 'widgets/booking_bar.dart';
import 'widgets/details_hero.dart';
import 'widgets/included_item.dart';
import 'widgets/info_tile.dart';
import 'widgets/quick_info_card.dart';
import 'widgets/rating_summary.dart';

class ServiceDetailsScreen extends StatelessWidget {
  const ServiceDetailsScreen({
    required this.palette,
    required this.isDark,
    required this.service,
    required this.onToggleTheme,
    required this.onBack,
    required this.onBook,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final ListingService service;
  final VoidCallback onToggleTheme;
  final VoidCallback onBack;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    const List<String> included = <String>[
      'تنظيف شامل لجميع الغرف',
      'استخدام أدوات احترافية معتمدة',
      'مواد تنظيف آمنة وصديقة للبيئة',
      'تعقيم وتطهير الأسطح',
      'ضمان جودة الخدمة لمدة 48 ساعة',
    ];

    return Scaffold(
      backgroundColor: palette.surface,
      body: Responsive.maxWidth(
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: ListView(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                children: <Widget>[
                  DetailsHero(
                    palette: palette,
                    isDark: isDark,
                    service: service,
                    onBack: onBack,
                    onToggleTheme: onToggleTheme,
                  ),
                  Transform.translate(
                    offset: const Offset(0, -14),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 130),
                      decoration: BoxDecoration(
                        color: palette.surface,
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(28)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          QuickInfoCard(palette: palette, service: service),
                          const SizedBox(height: AppSpacing.xxl),
                          _DetailsSection(
                            palette: palette,
                            title: 'وصف الخدمة',
                            child: Text(
                              'نقدم خدمة ${service.name} الاحترافية باستخدام أحدث المعدات وأفضل المواد. فريقنا المدرّب يضمن الحصول على نتائج مثالية مع الحفاظ على سلامة منزلك وصحة أسرتك.',
                              style: AppTextStyles.body(palette).copyWith(
                                  color: palette.reviewText, height: 1.65),
                            ),
                          ),
                          Divider(height: 28, color: palette.divider),
                          _DetailsSection(
                            palette: palette,
                            title: 'ما يشمله الطلب',
                            child: Column(
                              children: included.map((String item) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 9),
                                  child: IncludedItem(
                                      palette: palette, label: item),
                                );
                              }).toList(),
                            ),
                          ),
                          Divider(height: 28, color: palette.divider),
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: InfoTile(
                                  palette: palette,
                                  icon: Icons.timer_rounded,
                                  label: 'مدة التنفيذ',
                                  value: service.duration,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: InfoTile(
                                  palette: palette,
                                  icon: Icons.calendar_month_rounded,
                                  label: 'أقرب موعد',
                                  value: 'متاح اليوم',
                                  color: palette.success,
                                ),
                              ),
                            ],
                          ),
                          Divider(height: 30, color: palette.divider),
                          _DetailsSection(
                            palette: palette,
                            title: 'آراء العملاء',
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(Icons.star_rounded,
                                    color: AppColors.amber, size: 16),
                                const SizedBox(width: 3),
                                Text(
                                  '${service.rating} · ${service.reviews} تقييم',
                                  style: TextStyle(
                                      color: palette.body,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800),
                                ),
                              ],
                            ),
                            child: Column(
                              children: <Widget>[
                                RatingSummary(
                                    palette: palette, service: service),
                                const SizedBox(height: 14),
                                SizedBox(
                                  height: 138,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    itemCount: DummyData.detailReviews.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(width: 12),
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return TestimonialCard(
                                        item: DummyData.detailReviews[index],
                                        palette: palette,
                                        width: 240,
                                        compact: true,
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BookingBar(
                  palette: palette, service: service, onBook: onBook),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailsSection extends StatelessWidget {
  const _DetailsSection({
    required this.palette,
    required this.title,
    required this.child,
    this.trailing,
  });

  final AppPalette palette;
  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
                child: Text(title, style: AppTextStyles.sectionTitle(palette))),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 11),
        child,
      ],
    );
  }
}
