import 'package:flutter/material.dart';
import 'package:o21_watchlist_app/core/constants/app_colors.dart';
import '../../domain/entities/stock_entity.dart';
import 'price_widget.dart';

class StockTile extends StatelessWidget {
  final StockEntity stock;

  const StockTile({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stock.symbol,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                stock.exchange,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          PriceWidget(
            price: stock.price,
            change: stock.change,
            changePercentage: stock.changePercentage,
          ),
        ],
      ),
    );
  }
}