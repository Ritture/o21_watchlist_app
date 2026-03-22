import 'package:equatable/equatable.dart';
import '../../domain/entities/stock_entity.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistLoading extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  final List<StockEntity> stocks;

  const WatchlistLoaded({required this.stocks});

  @override
  List<Object?> get props => [stocks];
}

class WatchlistError extends WatchlistState {
  final String message;

  const WatchlistError({required this.message});

  @override
  List<Object?> get props => [message];
}