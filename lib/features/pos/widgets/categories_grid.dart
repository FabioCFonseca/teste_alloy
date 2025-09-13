import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:teste_flutter/utils/extension_methos/material_extensions_methods.dart';
import 'pos_widget_constants.dart';
import '../../catalog/entities/category.entity.dart';
import '../stores/pos.store.dart';
import 'category_card.dart';

class CategoriesGrid extends StatelessWidget {
  final PosStore posStore;

  const CategoriesGrid({
    super.key,
    required this.posStore,
  });

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (_) {
        final displayItems = posStore.displayCategories;
        final showAll = posStore.showAllCategories;
        final selectedCategory = posStore.selectedCategory;

        return _CategoriesGridBody(
          posStore: posStore,
          displayItems: displayItems,
          showAllCategories: showAll,
          selectedCategory: selectedCategory,
        );
      },
    );
  }
}

class _CategoriesGridBody extends StatelessWidget {
  final PosStore posStore;
  final List<Categoria> displayItems;
  final bool showAllCategories;
  final Categoria? selectedCategory;

  const _CategoriesGridBody({
    required this.posStore,
    required this.displayItems,
    required this.showAllCategories,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
    final isDesktop = constraints.maxWidth >= PosWidgetConstants.desktopBreakpointWidth;
    final cardWidth = isDesktop
      ? PosWidgetConstants.categoryCardWidthDesktop
      : PosWidgetConstants.categoryCardWidthMobile;
    final spacing = isDesktop
      ? PosWidgetConstants.spacingDesktop
      : PosWidgetConstants.spacingMobile;
    final padding = EdgeInsets.all(
      isDesktop ? PosWidgetConstants.paddingDesktop : PosWidgetConstants.paddingMobile);

        return Padding(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (posStore.hasActiveFilters)
                _FilterStatusIndicator(posStore: posStore),
              LayoutBuilder(
                builder: (context, wrapConstraints) {
                  final available = wrapConstraints.maxWidth;
                  final cardsPerRow =
                      ((available + spacing) / (cardWidth + spacing))
                          .floor()
                          .clamp(1, 10);
                  final maxItemsInTwoRows = cardsPerRow * 2;
                  final hasMoreItemsThanTwoRows =
                      displayItems.length > maxItemsInTwoRows;
                  final itemsToShow = showAllCategories
                      ? displayItems.length
                      : (hasMoreItemsThanTwoRows
                          ? maxItemsInTwoRows - 1
                          : displayItems.length);

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      ...displayItems.take(itemsToShow).map(
                        (cat) => CategoryCard(
                          category: cat,
                          isSelected: selectedCategory == cat,
                          onTap: () => posStore.setSelectedCategory(cat),
                        ),
                      ),
                      if (hasMoreItemsThanTwoRows && !showAllCategories)
                        _LoadMoreCard(
                          posStore: posStore,
                          width: cardWidth,
                          height: isDesktop ? 62.0 : 48.0,
                        ),
                      if (showAllCategories && hasMoreItemsThanTwoRows)
                        _ShowLessCard(
                          posStore: posStore,
                          width: cardWidth,
                          height: isDesktop ? 62.0 : 48.0,
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterStatusIndicator extends StatelessWidget {
  final PosStore posStore;
  const _FilterStatusIndicator({required this.posStore});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: PosWidgetConstants.spacingMobile),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: context.appColors.lightBlue,
  borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
        border: Border.all(color: context.appColors.lightBlue!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.filter_list,
            size: PosWidgetConstants.categoryIconSize - 2,
            color: context.appColors.lightBlue!,
          ),
          const SizedBox(width: PosWidgetConstants.smallGap * 2),
          Text(
            posStore.hasSearchFilter
                ? 'Buscando por: "${posStore.searchTermValue}"'
                : 'Filtros ativos',
            style: TextStyle(
              fontSize: 12,
              color: context.appColors.lightBlue!,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: PosWidgetConstants.smallGap * 2),
          GestureDetector(
            onTap: () => posStore.clearAllFilters(),
            child: Icon(
              Icons.close,
              size: 16,
              color: context.appColors.lightBlue!,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadMoreCard extends StatelessWidget {
  final PosStore posStore;
  final double width;
  final double height;
  const _LoadMoreCard({required this.posStore, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
  final isDesktop = MediaQuery.of(context).size.width >= PosWidgetConstants.desktopBreakpointWidth;
  final titleFontSize = isDesktop
    ? PosWidgetConstants.categoryTitleFontDesktop
    : PosWidgetConstants.categoryTitleFontMobile;
    final textColor = context.colorScheme.onSurface;

    return SizedBox(
      width: width,
      height: height,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          side: BorderSide(
            color: context.appColors.grey!,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => posStore.setShowAllCategories(true),
          borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: PosWidgetConstants.horizontalCardContentPadding),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.add_circle_outline, size: PosWidgetConstants.actionIconSize, color: (context.appColors.grey ?? textColor).withValues(alpha: .9)),
                const SizedBox(width: PosWidgetConstants.smallGap),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ver mais',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ShowLessCard extends StatelessWidget {
  final PosStore posStore;
  final double width;
  final double height;
  const _ShowLessCard({required this.posStore, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
  final isDesktop = MediaQuery.of(context).size.width >= PosWidgetConstants.desktopBreakpointWidth;
  final titleFontSize = isDesktop
    ? PosWidgetConstants.categoryTitleFontDesktop
    : PosWidgetConstants.categoryTitleFontMobile;
    final textColor = context.colorScheme.onSurface;

    return SizedBox(
      width: width,
      height: height,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          side: BorderSide(
            color: context.appColors.grey!,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => posStore.setShowAllCategories(false),
          borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: PosWidgetConstants.horizontalCardContentPadding),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.remove_circle_outline, size: PosWidgetConstants.actionIconSize, color: (context.appColors.grey ?? textColor).withValues(alpha: .9)),
                const SizedBox(width: PosWidgetConstants.smallGap),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ver menos',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: titleFontSize,
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
