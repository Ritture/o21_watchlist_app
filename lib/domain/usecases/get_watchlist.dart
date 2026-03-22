import 'package:o21_watchlist_app/domain/usecases/usecase.dart';
import '../entities/stock_entity.dart';
import '../repositories/watchlist_repository.dart';

class GetWatchlist implements UseCase<List<StockEntity>, NoParams> {
  final WatchlistRepository repository;

  GetWatchlist(this.repository);

  @override
  Future<List<StockEntity>> call(NoParams params) async {
    return await repository.getWatchlist();
  }
}