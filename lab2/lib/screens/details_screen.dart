import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../data/mock_data.dart';
import '../models/fitness_models.dart';
import '../widgets/app_network_image.dart';
import '../widgets/details_widgets.dart';

// Ecranul "30. Fitness" din Figma.
class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool _descriptionExpanded = false;

  @override
  Widget build(BuildContext context) {
    const gym = gymDetails;

    return Scaffold(
      body: _DetailsContent(
        gym: gym,
        expanded: _descriptionExpanded,
        onToggleDescription: () =>
            setState(() => _descriptionExpanded = !_descriptionExpanded),
      ),
      bottomNavigationBar: BookingBar(
        price: '\$${gym.priceAmount.toStringAsFixed(2)}',
        period: '/${gym.pricePeriod}',
        buttonLabel: gym.reserveLabel,
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ai rezervat la ${gym.name}')),
        ),
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  const _DetailsContent({
    required this.gym,
    required this.expanded,
    required this.onToggleDescription,
  });

  final GymDetails gym;
  final bool expanded;
  final VoidCallback onToggleDescription;

  // 1232 -> "1,232"
  String _formatCount(int value) => value.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        SizedBox(
          height: 280,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppNetworkImage(gym.heroImageUrl),
              Positioned(
                top: topPadding + 12,
                left: 16,
                child: CircleIconButton(
                  icon: Icons.arrow_back,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              Positioned(
                top: topPadding + 12,
                right: 16,
                child: const CircleIconButton(icon: Icons.more_vert),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.star, size: 16, color: AppColors.star),
                  const SizedBox(width: 4),
                  Text(
                    gym.rating.toStringAsFixed(1),
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    ' (${_formatCount(gym.reviewCount)} reviews)',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textGrey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                gym.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 6),
              Text(gym.location,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textGrey)),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Divider(height: 1, color: AppColors.border),
              ),
              Text(
                gym.description,
                maxLines: expanded ? null : 3,
                overflow:
                    expanded ? TextOverflow.visible : TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 12, height: 1.5, color: AppColors.textGrey),
              ),
              GestureDetector(
                onTap: onToggleDescription,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    expanded ? 'Read less' : 'Read more',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Amenities',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 3.2,
                children: [
                  for (final amenity in gym.amenities)
                    AmenityTile(amenity: amenity),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
