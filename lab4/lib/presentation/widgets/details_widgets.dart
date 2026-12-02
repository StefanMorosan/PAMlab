import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../domain/entities/fitness.dart';
import 'primary_button.dart';

// Butonul rotund semi-transparent de peste imagine (înapoi / mai multe).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({super.key, required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Colors.white24,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

// O căsuță din grila "Amenities".
class AmenityTile extends StatelessWidget {
  const AmenityTile({super.key, required this.amenity});

  final Amenity amenity;

  IconData get _icon {
    switch (amenity.id) {
      case 'showers':
        return Icons.shower_outlined;
      case 'lockers':
        return Icons.lock_outline;
      default:
        return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(_icon, size: 18, color: AppColors.iconGrey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              amenity.name,
              style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
            ),
          ),
        ],
      ),
    );
  }
}

// Bara de jos: Total + preț + butonul Reserve.
class BookingBar extends StatelessWidget {
  const BookingBar({
    super.key,
    required this.price,
    required this.period,
    required this.buttonLabel,
    required this.onPressed,
  });

  final String price;
  final String period;
  final String buttonLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total',
                      style:
                          TextStyle(fontSize: 12, color: AppColors.textGrey)),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      text: price,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.dark,
                      ),
                      children: [
                        TextSpan(
                          text: ' $period',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: 150,
                child: PrimaryButton(label: buttonLabel, onPressed: onPressed),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
