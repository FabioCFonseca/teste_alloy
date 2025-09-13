import 'package:flutter/material.dart';
import 'package:teste_flutter/features/catalog/entities/capa.entity.dart';
import 'package:teste_flutter/features/catalog/entities/category.entity.dart';
import 'package:teste_flutter/utils/extension_methos/material_extensions_methods.dart';
import 'pos_widget_constants.dart';

class CategoryCard extends StatelessWidget {
  final Categoria category;
  final VoidCallback? onTap;
  final bool isSelected;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
  final isDesktop = MediaQuery.of(context).size.width >= PosWidgetConstants.desktopBreakpointWidth;
  final cardWidth = isDesktop
    ? PosWidgetConstants.categoryCardWidthDesktop
    : PosWidgetConstants.categoryCardWidthMobile;
  final cardHeight = isDesktop
    ? PosWidgetConstants.categoryCardHeightDesktop
    : PosWidgetConstants.categoryCardHeightMobile;

    final _ComputedCategoryVisual v = _ComputedCategoryVisual.from(context, category, isDesktop);

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
      side: BorderSide(
        color: isSelected ? context.appColors.green! : context.appColors.darkGrey!,
        width: isSelected ? 2 : 1,
      ),
    );

    return SizedBox(
      width: cardWidth,
      height: cardHeight,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(PosWidgetConstants.cardBorderRadius),
          child: Ink(
            decoration: BoxDecoration(
              color: v.solidBg,
              image: v.backgroundImage != null
                  ? DecorationImage(
                      image: v.backgroundImage!,
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withValues(alpha: 0.15),
                        BlendMode.darken,
                      ),
                    )
                  : null,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (v.addGradient)
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black54,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                _CategoryInfo(
                  isDesktop: isDesktop,
                  titleFontSize: v.titleFontSize,
                  subtitleFontSize: v.subtitleFontSize,
                  category: category,
                  textColor: v.textColor,
                  subtitleColor: v.subtitleColor,
                  hasBackground: v.backgroundImage != null,
                ),
                if (isSelected) const _SelectedOverlay(),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

class _SelectedOverlay extends StatelessWidget {
  const _SelectedOverlay();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.10),
        border: Border.all(
          color: Colors.green.withValues(alpha: 0.30),
          width: .5,
        ),
      ),
    );
  }
}

class _CategoryInfo extends StatelessWidget {
  final bool isDesktop;
  final double titleFontSize;
  final double subtitleFontSize;
  final Categoria category;
  final Color textColor;
  final Color? subtitleColor;
  final bool hasBackground;

  const _CategoryInfo({
    required this.isDesktop,
    required this.titleFontSize,
    required this.subtitleFontSize,
    required this.category,
    required this.textColor,
    required this.subtitleColor,
    required this.hasBackground,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
  padding: const EdgeInsets.symmetric(horizontal: PosWidgetConstants.horizontalCardContentPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.circle_outlined,
            size: 18,
            color: textColor.withValues(alpha: 0.90),
          ),
          const SizedBox(width: PosWidgetConstants.smallGap),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  category.nome ?? '',
                  maxLines: isDesktop ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w600,
                    height: 1.1,
                    color: textColor,
                    shadows: hasBackground
                        ? const [
                            Shadow(
                              color: Colors.black54,
                              blurRadius: 4,
                              offset: Offset(0, 1),
                            ),
                          ]
                        : null,
                  ),
                ),
                if (isDesktop || category.totalItens > 0) ...[
                  const SizedBox(height: PosWidgetConstants.smallGap),
                  Text(
                    'Total: ${category.totalItens}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: subtitleFontSize,
                      height: 1.0,
                      color: subtitleColor,
                      shadows: hasBackground
                          ? const [
                              Shadow(
                                color: Colors.black54,
                                blurRadius: 4,
                                offset: Offset(0, 1),
                              ),
                            ]
                          : null,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ComputedCategoryVisual {
  final ImageProvider? backgroundImage;
  final bool addGradient;
  final Color textColor;
  final Color? subtitleColor;
  final Color? solidBg;
  final double titleFontSize;
  final double subtitleFontSize;

  _ComputedCategoryVisual({
    required this.backgroundImage,
    required this.addGradient,
    required this.textColor,
    required this.subtitleColor,
    required this.solidBg,
    required this.titleFontSize,
    required this.subtitleFontSize,
  });

  static _ComputedCategoryVisual from(BuildContext context, Categoria category, bool isDesktop) {
    final capa = category.capa;
    ImageProvider? backgroundImage;
    bool addGradient = false;
    Color textColor = Theme.of(context).colorScheme.onSurface;
    Color? subtitleColor;
    Color? solidBg;
    final double titleFontSize = isDesktop ? 14.0 : 12.0;
    final double subtitleFontSize = isDesktop ? 12.0 : 10.0;

    if (capa is CapaCor) {
      solidBg = _parseHexStatic(capa.corFundo) ?? Theme.of(context).colorScheme.surface;
      textColor = _parseHexStatic(capa.corFonte) ?? Theme.of(context).colorScheme.onSurface;
      subtitleColor = textColor.withValues(alpha: 0.85);
    } else if (capa is CapaImagem) {
      final chosenUrl = isDesktop
          ? capa.defaultUrl
          : (capa.mobile != null && capa.mobile!.trim().isNotEmpty
              ? capa.mobile
              : capa.defaultUrl);

      if (chosenUrl != null && chosenUrl.trim().isNotEmpty) {
        backgroundImage = _resolveProviderStatic(chosenUrl);
        addGradient = true;
      }

      final chosenFontColorHex = isDesktop
          ? (capa.corFonteDefault ?? capa.corFonteMobile)
          : (capa.corFonteMobile ?? capa.corFonteDefault);

      textColor = _parseHexStatic(chosenFontColorHex) ?? Colors.white;
      subtitleColor = textColor.withValues(alpha: 0.85);
    } else {
      textColor = Theme.of(context).colorScheme.onSurface;
      subtitleColor = Theme.of(context).textTheme.bodySmall?.color;
    }

    return _ComputedCategoryVisual(
      backgroundImage: backgroundImage,
      addGradient: addGradient,
      textColor: textColor,
      subtitleColor: subtitleColor,
      solidBg: solidBg,
      titleFontSize: titleFontSize,
      subtitleFontSize: subtitleFontSize,
    );
  }
}

Color? _parseHexStatic(String? hex) {
  if (hex == null) return null;
  var cleaned = hex.trim().replaceAll('#', '').toUpperCase();
  if (cleaned.isEmpty) return null;
  if (cleaned.length == 3) {
    cleaned = cleaned.split('').map((c) => '$c$c').join();
  }
  if (cleaned.length == 6) {
    cleaned = 'FF$cleaned';
  }
  if (cleaned.length != 8) return null;
  try {
    return Color(int.parse(cleaned, radix: 16));
  } catch (_) {
    return null;
  }
}

ImageProvider _resolveProviderStatic(String pathOrUrl) {
  if (pathOrUrl.startsWith('http://') || pathOrUrl.startsWith('https://')) {
    return NetworkImage(pathOrUrl);
  }
  return AssetImage(pathOrUrl);
}
