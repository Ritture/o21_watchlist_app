import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:o21_watchlist_app/core/constants/app_colors.dart';
import 'package:o21_watchlist_app/core/constants/app_strings.dart';

import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_state.dart';
import '../widgets/stock_tile.dart';
import 'edit_watchlist_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildMarketIndices(),
              const Divider(height: 1, color: AppColors.divider),
              _buildSearchBar(),
              _buildTabBar(),
              const Divider(height: 1, color: AppColors.divider),
              _buildActionRow(context),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildWatchlistTab(),
                    const Center(child: Text("Empty")),
                    const Center(child: Text("Empty")),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMarketIndices() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          // Left Index (SENSEX)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Flexible(
                      child: Text(
                        "SENSEX 18TH SEP 8...",
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      "BSE",
                      style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Text(
                      "1,225.55",
                      style: TextStyle(fontSize: 13, color: AppColors.textPrimary),
                    ),
                    SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        "144.50 (13.3...)",
                        style: TextStyle(fontSize: 12, color: AppColors.positive),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Vertical Divider
          Container(
            height: 35,
            width: 1,
            color: AppColors.divider,
            margin: const EdgeInsets.symmetric(horizontal: 12),
          ),

          // Right Index (NIFTY BANK)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "NIFTY BANK",
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary
                      ),
                    ),
                    Icon(Icons.chevron_right, size: 16, color: AppColors.textPrimary),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Text(
                      "54,170.15",
                      style: TextStyle(fontSize: 13, color: AppColors.textPrimary),
                    ),
                    SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        "-16.75 (-0.03...",
                        style: TextStyle(fontSize: 12, color: AppColors.negative),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  }

  Widget _indexItem(String value, String change, Color changeColor) {
    return Row(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(width: 6),
        Text(change, style: TextStyle(color: changeColor, fontSize: 13)),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          color: AppColors.searchBarBg,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.divider),
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: AppStrings.searchHint,
            hintStyle: TextStyle(color: AppColors.textSecondary, fontSize: 15),
            prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return const TabBar(
      labelColor: AppColors.textPrimary,
      unselectedLabelColor: AppColors.textSecondary,
      indicatorColor: AppColors.primary,
      indicatorWeight: 3,
      labelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      tabs: [
        Tab(text: AppStrings.tabWatchlist1),
        Tab(text: AppStrings.tabWatchlist5),
        Tab(text: AppStrings.tabWatchlist6),
      ],
    );
  }

  Widget _buildActionRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          OutlinedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditWatchlistScreen()),
              );
            },
            icon: const Icon(Icons.sort, size: 18, color: AppColors.textPrimary),
            label: const Text(
              AppStrings.sortBy,
              style: TextStyle(color: AppColors.textPrimary),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.divider),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWatchlistTab() {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is WatchlistLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is WatchlistLoaded) {
          if (state.stocks.isEmpty) {
            return const Center(child: Text(AppStrings.emptyWatchlist));
          }
          return ListView.builder(
            itemCount: state.stocks.length,
            itemBuilder: (context, index) {
              return StockTile(stock: state.stocks[index]);
            },
          );
        }

        return const SizedBox();
      },
    );
  }
