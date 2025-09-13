import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/pos.store.dart';
import 'item_card.dart';
import 'package:teste_flutter/utils/extension_methos/material_extensions_methods.dart';
import 'pos_widget_constants.dart';

class ItemsGrid extends StatelessWidget {
  final PosStore posStore;
  const ItemsGrid({super.key, required this.posStore});

  @override
  Widget build(BuildContext context) {
    return Observer(builder: (_) {
      final category = posStore.selectedCategory;
      if (category == null) return const SizedBox.shrink();
      return _ItemsGridBody(items: category.itens);
    });
  }
}

class _ItemsGridBody extends StatelessWidget {
  final List<dynamic> items;
  const _ItemsGridBody({required List? items}) : items = items ?? const [];

  @override
  Widget build(BuildContext context) {
    final background = context.appColors.lightGrey;
    if (items.isEmpty) {
      return Container(
        color: background,
        alignment: Alignment.center,
        child: _EmptyItemsMessage(),
      );
    }
    return Container(
      color: background,
      child: LayoutBuilder(
        builder: (context, constraints) {
      final isDesktop = constraints.maxWidth >= PosWidgetConstants.desktopBreakpointWidth;
      final itemWidth = isDesktop
        ? PosWidgetConstants.itemCardWidthDesktop
        : PosWidgetConstants.itemCardWidthMobile;
      final spacing = isDesktop
        ? PosWidgetConstants.spacingDesktop
        : PosWidgetConstants.spacingMobile;
      final padding = EdgeInsets.all(
        isDesktop ? PosWidgetConstants.paddingDesktop : PosWidgetConstants.paddingMobile);
          final availableWidth = constraints.maxWidth - padding.horizontal;
          final itemsPerRow = ((availableWidth + spacing) / (itemWidth + spacing)).floor().clamp(1, 10);
          return Padding(
            padding: padding,
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: itemsPerRow,
                crossAxisSpacing: spacing,
                mainAxisSpacing: spacing,
        childAspectRatio: itemWidth / PosWidgetConstants.itemCardHeight,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ItemCard(item: items[index], onTap: () {});
              },
            ),
          );
        },
      ),
    );
  }
}

class _EmptyItemsMessage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text(
      'No items in this category',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 16,
            color: context.appColors.grey,
          ),
      textAlign: TextAlign.center,
    );
  }
}
