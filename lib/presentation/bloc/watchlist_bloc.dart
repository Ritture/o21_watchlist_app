import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:o21_watchlist_app/domain/usecases/usecase.dart';
import '../../domain/usecases/get_watchlist.dart';
import '../../domain/usecases/save_watchlist_order.dart';
import '../../domain/usecases/reorder_watchlist.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlist getWatchlist;
  final SaveWatchlistOrder saveWatchlistOrder;
  final ReorderWatchlist reorderWatchlist;

  WatchlistBloc({
    required this.getWatchlist,
    required this.saveWatchlistOrder,
    required this.reorderWatchlist,
  }) : super(WatchlistLoading()) {
    on<LoadWatchlistEvent>(_onLoadWatchlist);
    on<ReorderWatchlistEvent>(_onReorderWatchlist);
  }

  Future<void> _onLoadWatchlist(
      LoadWatchlistEvent event,
      Emitter<WatchlistState> emit,
      ) async {
    emit(WatchlistLoading());
    try {
      final stocks = await getWatchlist(NoParams());
      emit(WatchlistLoaded(stocks: stocks));
    } catch (e) {
      emit(const WatchlistError(message: "Error loading data"));
    }
  }

  Future<void> _onReorderWatchlist(
      ReorderWatchlistEvent event,
      Emitter<WatchlistState> emit,
      ) async {
    if (state is WatchlistLoaded) {
      final currentState = state as WatchlistLoaded;

      final updatedList = reorderWatchlist(
        currentState.stocks,
        event.oldIndex,
        event.newIndex,
      );

      emit(WatchlistLoaded(stocks: updatedList));
      await saveWatchlistOrder(updatedList);
    }
  }
}