import 'package:flutter/material.dart';

import '../models/service_item.dart';
import '../models/testimonial.dart';
import '../theme/app_theme.dart';

const List<ServiceItem> services = [
  ServiceItem(
    name: 'Cleaning',
    description: 'Deep cleaning, routine care, and move-out refreshes.',
    icon: Icons.cleaning_services_rounded,
    accentColor: AppTheme.primary,
    priceLabel: 'from EGP 250',
    timeLabel: '2-4 hrs',
    badgeLabel: 'Top pick',
  ),
  ServiceItem(
    name: 'Home Maintenance',
    description: 'Preventive care for appliances, fixtures, and rooms.',
    icon: Icons.home_repair_service_rounded,
    accentColor: AppTheme.secondary,
    priceLabel: 'from EGP 180',
    timeLabel: 'Same day',
    badgeLabel: 'Reliable',
  ),
  ServiceItem(
    name: 'Repairs',
    description: 'Fast help for plumbing, electrical, and general fixes.',
    icon: Icons.construction_rounded,
    accentColor: AppTheme.softBlue,
    priceLabel: 'from EGP 150',
    timeLabel: '60 min',
    badgeLabel: 'Urgent',
  ),
  ServiceItem(
    name: 'Moving & Installation',
    description: 'Furniture assembly, mounting, and safe installation.',
    icon: Icons.inventory_2_rounded,
    accentColor: Color(0xFF7B61FF),
    priceLabel: 'from EGP 300',
    timeLabel: 'Today',
    badgeLabel: 'Careful',
  ),
  ServiceItem(
    name: 'Security Systems',
    description: 'Smart locks, cameras, alarms, and home protection.',
    icon: Icons.security_rounded,
    accentColor: Color(0xFF2E7D5B),
    priceLabel: 'from EGP 420',
    timeLabel: '1-2 hrs',
    badgeLabel: 'Secure',
  ),
  ServiceItem(
    name: 'Daily Services',
    description: 'Laundry, errands, small fixes, and trusted home help.',
    icon: Icons.local_laundry_service_rounded,
    accentColor: Color(0xFFDE7A22),
    priceLabel: 'from EGP 120',
    timeLabel: 'Daily',
    badgeLabel: 'Easy',
  ),
  ServiceItem(
    name: 'Outdoor Services',
    description: 'Garden care, patio cleaning, and exterior upkeep.',
    icon: Icons.yard_rounded,
    accentColor: Color(0xFF4A8F3A),
    priceLabel: 'from EGP 220',
    timeLabel: 'Morning',
    badgeLabel: 'Fresh',
  ),
];

const List<Testimonial> testimonials = [
  Testimonial(
    name: 'Maya Hassan',
    role: 'Apartment owner',
    initials: 'MH',
    rating: 5,
    feedback:
        'Booking was simple, the technician arrived on time, and the repair was finished neatly.',
    accentColor: AppTheme.primary,
    serviceName: 'Repairs',
  ),
  Testimonial(
    name: 'Omar Adel',
    role: 'New homeowner',
    initials: 'OA',
    rating: 4.8,
    feedback:
        'The cleaning team felt professional and careful. My place looked ready for guests.',
    accentColor: AppTheme.secondary,
    serviceName: 'Cleaning',
  ),
  Testimonial(
    name: 'Salma Nabil',
    role: 'Working parent',
    initials: 'SN',
    rating: 4.9,
    feedback:
        'I loved the clear pricing and status updates. It felt reliable from start to finish.',
    accentColor: AppTheme.softBlue,
    serviceName: 'Maintenance',
  ),
];
