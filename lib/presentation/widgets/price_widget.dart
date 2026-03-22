import 'package:flutter/material.dart';
import 'package:o21_watchlist_app/core/constants/app_colors.dart';


class PriceWidget extends StatelessWidget {
  final double price;
  final double change;
  final double changePercentage;

  const PriceWidget({
    super.key,
    required this.price,
    required this.change,
    required this.changePercentage,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = change >= 0;
    final color = isPositive ? AppColors.positive : AppColors.negative;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          price.toStringAsFixed(2),
          style: TextStyle(
            fontSize: 14,
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "${isPositive ? '' : ''}${change.toStringAsFixed(2)} (${changePercentage.toStringAsFixed(2)}%)",
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}