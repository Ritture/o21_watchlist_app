import '../entities/stock_entity.dart';

abstract class WatchlistRepository {
  Future<List<StockEntity>> getWatchlist();
  Future<void> saveWatchlistOrder(List<StockEntity> stocks);
}