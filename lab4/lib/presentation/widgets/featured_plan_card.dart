import 'package:flutter/material.dart';

import '../../domain/entities/fitness.dart';
import 'app_network_image.dart';
import 'primary_button.dart';

// Cardul mare din "Featured Plan".
class FeaturedPlanCard extends StatelessWidget {
  const FeaturedPlanCard({super.key, required this.plan, this.onStart});

  final FeaturedPlan plan;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 260,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(plan.imageUrl),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xEE101115), Color(0x33101115)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 160,
                    child: Text(
                      plan.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.fitness_center,
                          size: 12, color: Colors.white70),
                      const SizedBox(width: 4),
                      Text(
                        '${plan.duration}  •  ${plan.frequency}',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 10),
                      ),
                    ],
                  ),
                  const Spacer(),
                  PrimaryButton(
                    label: plan.actionLabel,
                    onPressed: onStart,
                    compact: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
