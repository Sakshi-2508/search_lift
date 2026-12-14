// lib/src/controllers/search_lift_controller.dart

typedef SearchField<T> = String Function(T item);

class SearchLiftController<T> {
  final List<T> items;
  final List<SearchField<T>> searchableFields;

  SearchLiftController({required this.items, required this.searchableFields});

  List<T> search(String query) {
    if (query.isEmpty) return items;

    final lowerQuery = query.toLowerCase();

    return items.where((item) {
      return searchableFields.any((field) {
        return field(item).toLowerCase().contains(lowerQuery);
      });
    }).toList();
  }
}
