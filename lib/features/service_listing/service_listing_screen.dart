import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/search_field.dart';
import '../../data/dummy_data.dart';
import '../../models/listing_service.dart';
import 'widgets/filter_chips_bar.dart';
import 'widgets/listing_app_bar.dart';
import 'widgets/listing_service_card.dart';

class ServiceListingScreen extends StatefulWidget {
  const ServiceListingScreen({
    required this.palette,
    required this.isDark,
    required this.onToggleTheme,
    required this.onBack,
    required this.onOpenDetails,
    super.key,
  });

  final AppPalette palette;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final VoidCallback onBack;
  final ValueChanged<ListingService> onOpenDetails;

  @override
  State<ServiceListingScreen> createState() => _ServiceListingScreenState();
}

class _ServiceListingScreenState extends State<ServiceListingScreen> {
  final TextEditingController _queryController = TextEditingController();
  String _query = '';
  String _activeChip = 'الكل';

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  List<ListingService> get _filteredServices {
    List<ListingService> items =
        DummyData.services.where((ListingService service) {
      if (_query.trim().isEmpty) {
        return true;
      }
      return service.name.contains(_query.trim()) ||
          service.description.contains(_query.trim());
    }).toList();

    switch (_activeChip) {
      case 'الأكثر طلبًا':
        items = items
            .where((ListingService service) =>
                service.reviews >= 200 || service.tag == 'الأكثر طلبًا')
            .toList();
      case 'الأعلى تقييمًا':
        items.sort((ListingService a, ListingService b) =>
            b.rating.compareTo(a.rating));
      case 'الأقرب':
        items.sort((ListingService a, ListingService b) =>
            a.duration.compareTo(b.duration));
      case 'الأحدث':
        items = items.reversed.toList();
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = widget.palette;
    final List<ListingService> services = _filteredServices;

    return Scaffold(
      backgroundColor: palette.surface,
      body: Responsive.maxWidth(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              ListingAppBar(
                palette: palette,
                isDark: widget.isDark,
                count: services.length,
                onBack: widget.onBack,
                onToggleTheme: widget.onToggleTheme,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Responsive.horizontalPadding(context)),
                child: AppSearchField(
                  palette: palette,
                  controller: _queryController,
                  onChanged: (String value) => setState(() => _query = value),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              FilterChipsBar(
                palette: palette,
                activeChip: _activeChip,
                onChanged: (String value) =>
                    setState(() => _activeChip = value),
              ),
              const SizedBox(height: AppSpacing.lg),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Responsive.horizontalPadding(context)),
                child: Row(
                  children: <Widget>[
                    Text('عرض ',
                        style: TextStyle(
                            color: palette.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                    Text('${services.length}',
                        style: TextStyle(
                            color: palette.text,
                            fontSize: 12,
                            fontWeight: FontWeight.w900)),
                    Text(' نتيجة',
                        style: TextStyle(
                            color: palette.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.chevron_left_rounded, size: 16),
                      label: const Text('ترتيب'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        textStyle: const TextStyle(
                            fontWeight: FontWeight.w900, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(
                child: services.isEmpty
                    ? EmptyState(
                        palette: palette,
                        icon: Icons.search_off_rounded,
                        title: 'لا توجد نتائج',
                        subtitle: 'لا توجد نتائج لـ "$_query"',
                      )
                    : ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          Responsive.horizontalPadding(context),
                          0,
                          Responsive.horizontalPadding(context),
                          MediaQuery.paddingOf(context).bottom + AppSpacing.xxl,
                        ),
                        physics: const BouncingScrollPhysics(),
                        itemCount: services.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: AppSpacing.lg),
                        itemBuilder: (BuildContext context, int index) {
                          return ListingServiceCard(
                            palette: palette,
                            service: services[index],
                            onTap: () => widget.onOpenDetails(services[index]),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
