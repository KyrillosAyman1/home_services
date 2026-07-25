import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radii.dart';
import '../../../core/utils/responsive.dart';

class PromoCard extends StatelessWidget {
  const PromoCard({
    required this.palette,
    required this.claimed,
    required this.onClaim,
    super.key,
  });

  final AppPalette palette;
  final bool claimed;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: Responsive.horizontalPadding(context)),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.promoGradient,
        borderRadius: BorderRadius.circular(AppRadii.xl),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.alpha(AppColors.primary, 0.30),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.alpha(Colors.white, 0.16),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.card_giftcard_rounded,
                color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'خصم 20% على أول طلب!',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 3),
                Text(
                  'كود: AYSERVICE20 · ينتهي 31 يوليو',
                  style: TextStyle(
                      color: AppColors.alpha(Colors.white, 0.76),
                      fontSize: 11,
                      fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onClaim,
            style: TextButton.styleFrom(
              backgroundColor:
                  claimed ? AppColors.alpha(Colors.white, 0.26) : Colors.white,
              foregroundColor: claimed ? Colors.white : AppColors.primaryDark,
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(claimed ? 'تم' : 'احصل عليه',
                style:
                    const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
