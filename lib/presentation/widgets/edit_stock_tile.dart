import 'package:flutter/material.dart';
import 'package:o21_watchlist_app/core/constants/app_colors.dart';

import '../../domain/entities/stock_entity.dart';

class EditStockTile extends StatelessWidget {
  final StockEntity stock;
  final int index;

  const EditStockTile({
    super.key,
    required this.stock,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          ReorderableDragStartListener(
            index: index,
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, top: 4, bottom: 4),
              child: const Icon(Icons.drag_handle, color: AppColors.textPrimary),
            ),
          ),
          Expanded(
            child: Text(
              stock.symbol,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          ),
          InkWell(
            onTap: () {
              // Delete action future logic
            },
            child: const Icon(Icons.delete, color: AppColors.textPrimary, size: 22),
          ),
        ],
      ),
    );
  }
}