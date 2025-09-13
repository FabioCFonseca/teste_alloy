import 'package:mobx/mobx.dart';
import '../../catalog/entities/category.entity.dart';

part 'pos.store.g.dart';

class PosStore = _PosStoreBase with _$PosStore;

abstract class _PosStoreBase with Store {
  @observable
  List<Categoria> categorias = [];

  @observable
  List<Categoria> filteredCategorias = [];

  @observable
  Categoria? selectedCategory;

  @observable
  bool showAllCategories = false;

  @observable
  String searchTerm = '';

  @observable
  bool showOnlyAvailable = false;

  @action
  void setCategorias(List<Categoria> newCategorias) {
    categorias = List.from(newCategorias);
    _applyFilters();
  }

  @action
  void setSearchTerm(String term) {
    searchTerm = term;
    _applyFilters();
  }

  @action
  void toggleAvailabilityFilter() {
    showOnlyAvailable = !showOnlyAvailable;
    _applyFilters();
  }

  @action
  void clearSearchTerm() {
    searchTerm = '';
    _applyFilters();
  }

  @action
  void clearAllFilters() {
    searchTerm = '';
    showOnlyAvailable = false;
    _applyFilters();
  }

  @action
  void setAvailabilityFilter(bool value) {
    showOnlyAvailable = value;
    _applyFilters();
  }

  @action
  void setSelectedCategory(Categoria? category) {
    selectedCategory = category;
    showAllCategories = false;
  }

  @action
  void setShowAllCategories(bool value) {
    showAllCategories = value;
  }

  @action
  void _applyFilters() {
    var filtered = categorias.where((categoria) {
      if (searchTerm.isNotEmpty) {
        final searchLower = searchTerm.toLowerCase();
        
        bool categoryNameMatches = categoria.nome?.toLowerCase().contains(searchLower) ?? false;
        
        bool hasMatchingItems = false;
        if (categoria.itens != null && categoria.itens!.isNotEmpty) {
          hasMatchingItems = categoria.itens!.any((item) => 
            item.nome.toLowerCase().contains(searchLower)
          );
        }
        
        if (!categoryNameMatches && !hasMatchingItems) {
          return false;
        }
      }

      if (showOnlyAvailable && categoria.totalItens == 0) {
        return false;
      }

      return true;
    }).toList();

    filteredCategorias = List.from(filtered);
  }

  List<Categoria> get displayCategories {
    return filteredCategorias;
  }

  bool get hasMoreCategories {
    return filteredCategorias.length > 6;
  }

  bool get hasActiveFilters => searchTerm.isNotEmpty || showOnlyAvailable;
  
  bool get hasSearchFilter => searchTerm.isNotEmpty;
  
  int get totalCategories => categorias.length;
  
  int get filteredCategoriesCount => filteredCategorias.length;
  
  String get searchTermValue => searchTerm;
}
