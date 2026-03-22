import '../../domain/entities/stock_entity.dart';

class StockModel extends StockEntity {
  const StockModel({
    required super.id,
    required super.symbol,
    required super.exchange,
    required super.price,
    required super.change,
    required super.changePercentage,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'],
      symbol: json['symbol'],
      exchange: json['exchange'],
      price: json['price'].toDouble(),
      change: json['change'].toDouble(),
      changePercentage: json['changePercentage'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'symbol': symbol,
      'exchange': exchange,
      'price': price,
      'change': change,
      'changePercentage': changePercentage,
    };
  }
}