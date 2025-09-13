import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/pos.store.dart';
import '../../catalog/stores/catalog.store.dart';
import '../../../shared/widgets/custom_app_bar.widget.dart';
import 'categories_grid.dart';
import 'items_grid.dart';

class PosPage extends StatefulWidget {
  const PosPage({super.key});

  @override
  State<PosPage> createState() => _PosPageState();
}

class _PosPageState extends State<PosPage> {
  late final PosStore posStore;
  late final CatalogStore catalogStore;

  @override
  void initState() {
    super.initState();
    posStore = GetIt.I<PosStore>();
    catalogStore = GetIt.I<CatalogStore>();
    _loadCatalogData();
  }

  Future<void> _loadCatalogData() async {
    await catalogStore.initStore();
    posStore.setCategorias(catalogStore.categorias);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        storeName: 'Teste Flutter Store',
        onSearchChanged: (searchTerm) {
          posStore.setSearchTerm(searchTerm ?? '');
        },
        onFilterPressed: () {
          posStore.toggleAvailabilityFilter();
        },
      ),
      body: Observer(
        builder: (_) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                children: [
                  CategoriesGrid(posStore: posStore),
                  const Divider(height: 1),
                  Expanded(child: ItemsGrid(posStore: posStore)),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
