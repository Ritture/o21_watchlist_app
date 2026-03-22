import '../../domain/entities/stock_entity.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/watchlist_local_data_source.dart';
import '../models/stock_model.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistLocalDataSource localDataSource;

  WatchlistRepositoryImpl({required this.localDataSource});

  @override
  Future<List<StockEntity>> getWatchlist() async {
    return await localDataSource.getCachedWatchlist();
  }

  @override
  Future<void> saveWatchlistOrder(List<StockEntity> stocks) async {
    final stockModels = stocks.map((e) => StockModel(
      id: e.id,
      symbol: e.symbol,
      exchange: e.exchange,
      price: e.price,
      change: e.change,
      changePercentage: e.changePercentage,
    )).toList();

    await localDataSource.cacheWatchlist(stockModels);
  }
}