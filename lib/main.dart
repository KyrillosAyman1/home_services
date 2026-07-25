import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/constants/app_colors.dart';
import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'data/dummy_data.dart';
import 'features/booking/booking_screen.dart';
import 'features/home/home_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/service_details/service_details_screen.dart';
import 'features/service_listing/service_listing_screen.dart';
import 'models/listing_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HomeServicesApp());
}

enum AppRoute {
  home,
  serviceListing,
  serviceDetails,
  booking,
  profile,
}

class HomeServicesApp extends StatefulWidget {
  const HomeServicesApp({super.key});

  @override
  State<HomeServicesApp> createState() => _HomeServicesAppState();
}

class _HomeServicesAppState extends State<HomeServicesApp> {
  bool _isDark = true;
  AppRoute _route = AppRoute.home;
  AppRoute _bookingReturnRoute = AppRoute.home;
  ListingService _selectedService = DummyData.services.first;

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
  }

  void _openListing() {
    setState(() => _route = AppRoute.serviceListing);
  }

  void _openDetails(ListingService service) {
    setState(() {
      _selectedService = service;
      _route = AppRoute.serviceDetails;
    });
  }

  void _openBooking(
      {required ListingService service, required AppRoute returnRoute}) {
    setState(() {
      _selectedService = service;
      _bookingReturnRoute = returnRoute;
      _route = AppRoute.booking;
    });
  }

  void _goBackFromBooking() {
    setState(() => _route = _bookingReturnRoute);
  }

  void _handleNavTap(int index) {
    setState(() {
      if (index == 2) {
        _bookingReturnRoute =
            _route == AppRoute.booking ? AppRoute.home : _route;
        _route = AppRoute.booking;
        return;
      }

      _route = switch (index) {
        0 => AppRoute.home,
        1 => AppRoute.serviceListing,
        3 => AppRoute.profile,
        _ => AppRoute.home,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = AppPalette(isDark: _isDark);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: palette.surface,
        systemNavigationBarColor: palette.surface,
        statusBarIconBrightness: _isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: _isDark ? Brightness.dark : Brightness.light,
      ),
    );

    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      theme: AppTheme.build(palette),
      builder: (BuildContext context, Widget? child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        color: palette.pageBg,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 240),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _buildRoute(palette),
        ),
      ),
    );
  }

  Widget _buildRoute(AppPalette palette) {
    return switch (_route) {
      AppRoute.home => HomeScreen(
          key: const ValueKey<String>('home'),
          palette: palette,
          isDark: _isDark,
          onToggleTheme: _toggleTheme,
          onOpenListing: _openListing,
          onNavTap: _handleNavTap,
        ),
      AppRoute.serviceListing => ServiceListingScreen(
          key: const ValueKey<String>('listing'),
          palette: palette,
          isDark: _isDark,
          onToggleTheme: _toggleTheme,
          onBack: () => _handleNavTap(0),
          onOpenDetails: _openDetails,
        ),
      AppRoute.serviceDetails => ServiceDetailsScreen(
          key: const ValueKey<String>('details'),
          palette: palette,
          isDark: _isDark,
          service: _selectedService,
          onToggleTheme: _toggleTheme,
          onBack: _openListing,
          onBook: () => _openBooking(
            service: _selectedService,
            returnRoute: AppRoute.serviceDetails,
          ),
        ),
      AppRoute.booking => BookingScreen(
          key: const ValueKey<String>('booking'),
          palette: palette,
          isDark: _isDark,
          service: _selectedService,
          onToggleTheme: _toggleTheme,
          onBack: _goBackFromBooking,
          onNavTap: _handleNavTap,
        ),
      AppRoute.profile => ProfileScreen(
          key: const ValueKey<String>('profile'),
          palette: palette,
          isDark: _isDark,
          onToggleTheme: _toggleTheme,
          onNavTap: _handleNavTap,
        ),
    };
  }
}
