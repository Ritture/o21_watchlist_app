import '../models/stock_model.dart';

abstract class WatchlistLocalDataSource {
  Future<List<StockModel>> getCachedWatchlist();
  Future<void> cacheWatchlist(List<StockModel> stocks);
}

class WatchlistLocalDataSourceImpl implements WatchlistLocalDataSource {
  List<StockModel> _mockCache = const [
    StockModel(id: "1", symbol: "RELIANCE", exchange: "NSE | EQ", price: 1374.10, change: -4.40, changePercentage: -0.32),
    StockModel(id: "2", symbol: "HDFCBANK", exchange: "NSE | EQ", price: 966.95, change: 0.85, changePercentage: 0.09),
    StockModel(id: "3", symbol: "ASIANPAINT", exchange: "NSE | EQ", price: 2537.40, change: 6.60, changePercentage: 0.26),
    StockModel(id: "4", symbol: "NIFTY IT", exchange: "IDX", price: 35187.30, change: 876.86, changePercentage: 2.56),
    StockModel(id: "5", symbol: "RELIANCE SEP 1880 CE", exchange: "NSE | Monthly", price: 0.00, change: 0.00, changePercentage: 0.00),
    StockModel(id: "6", symbol: "RELIANCE SEP 1370 PE", exchange: "NSE | Monthly", price: 19.20, change: 1.00, changePercentage: 5.49),
    StockModel(id: "7", symbol: "MRF", exchange: "NSE | EQ", price: 147625.00, change: 550.00, changePercentage: 0.37),
  ];

  @override
  Future<List<StockModel>> getCachedWatchlist() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockCache;
  }

  @override
  Future<void> cacheWatchlist(List<StockModel> stocks) async {
    _mockCache = stocks;
  }
}