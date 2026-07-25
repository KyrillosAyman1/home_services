import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../models/home_stat.dart';
import '../models/listing_service.dart';
import '../models/service_category.dart';
import '../models/testimonial.dart';

class DummyData {
  const DummyData._();

  static const List<HomeStat> stats = <HomeStat>[
    HomeStat(value: '12K+', label: 'طلب ناجح'),
    HomeStat(value: '4.9', label: 'تقييم العملاء'),
    HomeStat(value: '24/7', label: 'دعم متاح'),
  ];

  static const List<ServiceCategory> categories = <ServiceCategory>[
    ServiceCategory(
      name: 'تنظيف',
      description: 'تنظيف عميق واحترافي للمنزل',
      icon: Icons.cleaning_services_rounded,
      colors: <Color>[AppColors.primary, AppColors.primaryDark],
    ),
    ServiceCategory(
      name: 'صيانة',
      description: 'صيانة شاملة لجميع أجهزة المنزل',
      icon: Icons.handyman_rounded,
      colors: <Color>[AppColors.violet, AppColors.violetDark],
    ),
    ServiceCategory(
      name: 'إصلاحات',
      description: 'إصلاح سريع وموثوق للأعطال',
      icon: Icons.build_circle_rounded,
      colors: <Color>[AppColors.red, AppColors.redDark],
    ),
    ServiceCategory(
      name: 'نقل وتركيب',
      description: 'نقل أثاث وتركيب باحترافية',
      icon: Icons.local_shipping_rounded,
      colors: <Color>[AppColors.orange, AppColors.orangeDark],
    ),
    ServiceCategory(
      name: 'أمن وحماية',
      description: 'كاميرات وأنظمة إنذار ذكية',
      icon: Icons.verified_user_rounded,
      colors: <Color>[AppColors.emerald, AppColors.emeraldDark],
    ),
    ServiceCategory(
      name: 'خدمات يومية',
      description: 'غسيل وطبخ وأعمال منزلية',
      icon: Icons.home_repair_service_rounded,
      colors: <Color>[AppColors.cyan, AppColors.cyanDark],
    ),
    ServiceCategory(
      name: 'حدائق',
      description: 'عناية بالحدائق والمساحات الخضراء',
      icon: Icons.yard_rounded,
      colors: <Color>[AppColors.green, AppColors.greenDark],
    ),
  ];

  static const List<ListingService> services = <ListingService>[
    ListingService(
      name: 'تنظيف المنازل',
      description:
          'تنظيف شامل ومتكامل لجميع غرف المنزل باستخدام أدوات ومواد احترافية',
      rating: 4.9,
      reviews: 312,
      price: '150 جنيه',
      duration: '3-4 ساعات',
      colors: <Color>[AppColors.primary, AppColors.primaryDark],
      imageUrl:
          'https://images.unsplash.com/photo-1581578731548-c64695cc6952?auto=format&fit=crop&w=1200&q=80',
      tag: 'الأكثر طلبًا',
    ),
    ListingService(
      name: 'تنظيف السجاد',
      description:
          'إزالة البقع العنيدة والأتربة من جميع أنواع السجاد بمعدات متخصصة',
      rating: 4.8,
      reviews: 218,
      price: '80 جنيه',
      duration: '1-2 ساعة',
      colors: <Color>[AppColors.violet, AppColors.violetDark],
      imageUrl: 'https://source.unsplash.com/cpIgNaazQ6w/1200x800',
    ),
    ListingService(
      name: 'تنظيف المكيفات',
      description: 'تنظيف وصيانة وحدات التكييف الداخلية والخارجية وتعقيمها',
      rating: 4.7,
      reviews: 185,
      price: '120 جنيه',
      duration: '2-3 ساعات',
      colors: <Color>[AppColors.cyan, AppColors.cyanDark],
      imageUrl:
          'https://images.pexels.com/photos/6195122/pexels-photo-6195122.jpeg?auto=compress&cs=tinysrgb&w=1200',
      tag: 'عرض مميز',
    ),
    ListingService(
      name: 'تنظيف المكاتب',
      description: 'خدمات تنظيف احترافية للشركات والمؤسسات في أوقات مرنة',
      rating: 4.9,
      reviews: 143,
      price: '200 جنيه',
      duration: '4-6 ساعات',
      colors: <Color>[AppColors.emerald, AppColors.emeraldDark],
      imageUrl:
          'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1200&q=80',
    ),
    ListingService(
      name: 'تنظيف الزجاج',
      description: 'تلميع الزجاج الخارجي والداخلي بأدوات متخصصة ومواد آمنة',
      rating: 4.6,
      reviews: 97,
      price: '60 جنيه',
      duration: '1-2 ساعة',
      colors: <Color>[AppColors.orange, AppColors.orangeDark],
      imageUrl:
          'https://images.unsplash.com/photo-1484632152040-840235adc262?auto=format&fit=crop&w=1200&q=80',
    ),
  ];

  static const List<Testimonial> homeTestimonials = <Testimonial>[
    Testimonial(
      name: 'سارة محمد',
      location: 'سوهاج',
      rating: 5,
      review:
          'خدمة رائعة جداً! الفريق وصل في الموعد المحدد وأنجز العمل باحترافية عالية. المنزل بقى نظيف زي الفندق.',
      service: 'تنظيف عميق',
      initials: 'سم',
      colors: <Color>[AppColors.primary, AppColors.violet],
    ),
    Testimonial(
      name: 'أحمد خالد',
      location: 'سوهاج',
      rating: 5,
      review:
          'تعاملت مع فريق الصيانة وكانوا محترفين جداً. شخّصوا المشكلة بسرعة وحلّوها بدون أي تعقيد.',
      service: 'صيانة أجهزة',
      initials: 'أخ',
      colors: <Color>[AppColors.emerald, AppColors.cyan],
    ),
    Testimonial(
      name: 'منى عبدالله',
      location: 'سوهاج',
      rating: 5,
      review:
          'ركّبوا نظام الكاميرات بشكل احترافي جداً وشرحوا كيفية الاستخدام بكل وضوح. أشعر بأمان كامل الآن.',
      service: 'أمن وحماية',
      initials: 'مع',
      colors: <Color>[AppColors.red, AppColors.orange],
    ),
    Testimonial(
      name: 'عمر حسن',
      location: 'سوهاج',
      rating: 5,
      review:
          'نقلوا أثاثي بعناية فائقة ولم يتعرض لأي خدش. الفريق كان متعاوناً ومحترماً. ممتاز جداً!',
      service: 'نقل أثاث',
      initials: 'عح',
      colors: <Color>[AppColors.violet, AppColors.primary],
    ),
  ];

  static const List<Testimonial> detailReviews = <Testimonial>[
    Testimonial(
      name: 'هناء سعيد',
      location: 'سوهاج',
      rating: 5,
      review: 'عمل رائع ونظيف جداً، الفريق محترف ومنظم.',
      service: 'تنظيف المنازل',
      initials: 'هس',
      colors: <Color>[AppColors.primary, AppColors.violet],
    ),
    Testimonial(
      name: 'محمد فاروق',
      location: 'سوهاج',
      rating: 5,
      review: 'وصلوا بالموعد بالضبط وخلّصوا الشغل بسرعة.',
      service: 'تنظيف المنازل',
      initials: 'مف',
      colors: <Color>[AppColors.emerald, AppColors.cyan],
    ),
    Testimonial(
      name: 'ريم عادل',
      location: 'سوهاج',
      rating: 4,
      review: 'خدمة ممتازة وسعر مناسب جداً للمستوى.',
      service: 'تنظيف المنازل',
      initials: 'رع',
      colors: <Color>[AppColors.red, AppColors.orange],
    ),
  ];
}
