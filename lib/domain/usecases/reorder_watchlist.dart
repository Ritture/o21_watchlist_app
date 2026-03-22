import '../entities/stock_entity.dart';

class ReorderWatchlist {
  List<StockEntity> call(
      List<StockEntity> list,
      int oldIndex,
      int newIndex,
      ) {
    final updatedList = List<StockEntity>.from(list);

    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    final item = updatedList.removeAt(oldIndex);
    updatedList.insert(newIndex, item);

    return updatedList;
  }
}