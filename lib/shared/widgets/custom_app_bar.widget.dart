import 'package:flutter/material.dart';
import 'package:teste_flutter/shared/widgets/search_input.widget.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String storeName;
  final Function(String?)? onSearchChanged;
  final VoidCallback? onFilterPressed;

  const CustomAppBar({
    super.key,
    required this.storeName,
    this.onSearchChanged,
    this.onFilterPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 600) {
                return _buildMobileLayout();
              }
              else {
                return _buildDesktopLayout();
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const IconButton(
              onPressed: null,
              icon: Icon(
                Icons.arrow_back,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildTitleColumn(),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: SearchInput(
                onChanged: onSearchChanged ?? (value) {},
                placeholder: 'Buscar',
                width: null,
              ),
            ),
            const SizedBox(width: 12),
            _buildFilterButton(),
          ],
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      spacing: 12,
      children: [
        const IconButton(
          onPressed: null,
          icon: Icon(
            Icons.arrow_back,
            color: Colors.black87,
          ),
        ),
        const SizedBox(width: 12),
        _buildTitleColumn(),
        SearchInput(
          onChanged: onSearchChanged ?? (value) {},
          placeholder: 'Buscar',
          width: 250,
        ),
        _buildFilterButton(),
      ],
    );
  }

  Widget _buildTitleColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Criando pedido',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 2),
        LayoutBuilder(
          builder: (context, constraints) {
            return ConstrainedBox(
              constraints: BoxConstraints(maxWidth: constraints.maxWidth),
              child: Text(
                'Loja: $storeName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black54,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFilterButton() {
    return FilledButton(
      onPressed: onFilterPressed ?? () {},
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        minimumSize: const Size(0, 36),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.filter_list,
            size: 16,
            color: Colors.white,
          ),
          SizedBox(width: 6),
          Text(
            'Filtrar',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(150);
}
