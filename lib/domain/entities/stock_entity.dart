

import 'package:equatable/equatable.dart';

class StockEntity extends Equatable {
  final String id;
  final String symbol;
  final String exchange;
  final double price;
  final double change;
  final double changePercentage;

  const StockEntity({
    required this.id,
    required this.symbol,
    required this.exchange,
    required this.price,
    required this.change,
    required this.changePercentage,
  });

  @override
  List<Object?> get props => [id, symbol, exchange, price, change, changePercentage];
}