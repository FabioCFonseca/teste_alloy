import 'package:flutter/material.dart';
import 'package:teste_flutter/features/catalog/entities/item_categoria.entity.dart';
import 'package:teste_flutter/utils/extension_methos/material_extensions_methods.dart';
import 'pos_widget_constants.dart';

class ItemCard extends StatelessWidget {
  final ItemCategoria item;
  final VoidCallback? onTap;
  const ItemCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
  final isDesktop = MediaQuery.of(context).size.width >= PosWidgetConstants.desktopBreakpointWidth;
  final cardWidth = isDesktop
    ? PosWidgetConstants.itemCardWidthDesktop
    : PosWidgetConstants.itemCardWidthMobile;
  const cardHeight = PosWidgetConstants.itemCardHeight;
    return SizedBox(
      width: cardWidth,
      height: cardHeight,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          side: BorderSide(
            color: context.appColors.grey ?? Colors.grey,
            width: 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
            borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          child: Padding(
            padding: const EdgeInsets.all(PosWidgetConstants.cardInternalPadding),
            child: _ItemCardBody(item: item),
          ),
        ),
      ),
    );
  }
}

class _ItemCardBody extends StatelessWidget {
  final ItemCategoria item;
  const _ItemCardBody({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
  Expanded(flex: 3, child: _ItemImage(item: item)),
  const SizedBox(height: PosWidgetConstants.mediumGap),
  Expanded(flex: 1, child: _ItemTitle(item: item)),
  const SizedBox(height: PosWidgetConstants.mediumGap),
        _ItemPrice(item: item),
      ],
    );
  }
}

class _ItemImage extends StatelessWidget {
  final ItemCategoria item;
  const _ItemImage({required this.item});

  @override
  Widget build(BuildContext context) {
    final placeholderColor = context.appColors.lightGrey ?? Colors.grey[200]!;
    final iconColor = context.appColors.grey ?? Colors.grey;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(PosWidgetConstants.innerImageRadius),
        color: placeholderColor,
      ),
      child: ClipRRect(
    borderRadius: BorderRadius.circular(PosWidgetConstants.innerImageRadius),
        child: (item.fotoPrincipal != null && item.fotoPrincipal!.isNotEmpty)
            ? Image.network(
                item.fotoPrincipal!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: placeholderColor,
          child: Icon(Icons.fastfood, size: 40, color: iconColor),
                  );
                },
              )
            : Container(
                color: placeholderColor,
        child: Icon(Icons.fastfood, size: 40, color: iconColor),
              ),
      ),
    );
  }
}

class _ItemTitle extends StatelessWidget {
  final ItemCategoria item;
  const _ItemTitle({required this.item});

  @override
  Widget build(BuildContext context) {
    return Text(
      item.nome,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: PosWidgetConstants.itemTitleFont,
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
      textAlign: TextAlign.center,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _ItemPrice extends StatelessWidget {
  final ItemCategoria item;
  const _ItemPrice({required this.item});

  @override
  Widget build(BuildContext context) {
    return Text(
      'R\$ ${item.preco.toStringAsFixed(2)}',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: PosWidgetConstants.itemPriceFont,
            fontWeight: FontWeight.w700,
            color: item.statusPromocao ? context.appColors.green : Colors.black,
          ),
      textAlign: TextAlign.center,
    );
  }
}
