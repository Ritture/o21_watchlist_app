import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object> get props => [];
}

class LoadWatchlistEvent extends WatchlistEvent {}

class ReorderWatchlistEvent extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderWatchlistEvent({
    required this.oldIndex,
    required this.newIndex,
  });

  @override
  List<Object> get props => [oldIndex, newIndex];
}