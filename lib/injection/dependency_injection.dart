import 'package:get_it/get_it.dart';
import 'package:o21_watchlist_app/data/datasources/watchlist_local_data_source.dart';
import 'package:o21_watchlist_app/data/repositories/watchlist_repository_impl.dart';
import 'package:o21_watchlist_app/domain/repositories/watchlist_repository.dart';
import 'package:o21_watchlist_app/domain/usecases/get_watchlist.dart';
import 'package:o21_watchlist_app/domain/usecases/reorder_watchlist.dart';
import 'package:o21_watchlist_app/domain/usecases/save_watchlist_order.dart';
import 'package:o21_watchlist_app/presentation/bloc/watchlist_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(
        () => WatchlistBloc(
      getWatchlist: sl(),
      saveWatchlistOrder: sl(),
      reorderWatchlist: sl(),
    ),
  );

  sl.registerLazySingleton(() => GetWatchlist(sl()));
  sl.registerLazySingleton(() => SaveWatchlistOrder(sl()));
  sl.registerLazySingleton(() => ReorderWatchlist());

  sl.registerLazySingleton<WatchlistRepository>(
        () => WatchlistRepositoryImpl(localDataSource: sl()),
  );

  sl.registerLazySingleton<WatchlistLocalDataSource>(
        () => WatchlistLocalDataSourceImpl(),
  );
}