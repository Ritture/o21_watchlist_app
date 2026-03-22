
import 'package:o21_watchlist_app/domain/usecases/usecase.dart';

import '../entities/stock_entity.dart';
import '../repositories/watchlist_repository.dart';

class SaveWatchlistOrder implements UseCase<void, List<StockEntity>> {
  final WatchlistRepository repository;

  SaveWatchlistOrder(this.repository);

  @override
  Future<void> call(List<StockEntity> params) async {
    return await repository.saveWatchlistOrder(params);
  }
}