
# Teste Técnico - Seleção de Categorias e Itens

Este projeto teste para adição de feature em projeto existente

## 🚀 Passos para Executar o Projeto
1. Instalar dependências:
   ```bash
   flutter pub get
   ```
2. Gerar código (MobX / JsonSerializable / Build Runner):
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
   (Ou modo watch durante o desenvolvimento):
   ```bash
   flutter pub run build_runner watch --delete-conflicting-outputs
   ```
3. Rodar aplicação:
   ```bash
   flutter run
   ```

---

# 📦 Módulo POS – Documentação das Alterações e Arquitetura


## 🏗️ Arquitetura do Módulo POS
Estrutura principal (em `lib/features/pos`):

```
widgets/
  categories_grid.dart
  category_card.dart
  items_grid.dart
  item_card.dart
  pos_widget_constants.dart
  pos.page.dart
stores/
  pos.store.dart (+ gerado)
services/
  example.service.dart
```

### Componentes
- **PosPage**: Orquestra a tela – barra de busca/filtros + grid de categorias + grid de itens.
- **CategoriesGrid**: Calcula responsivamente a quantidade de cartões por linha; controla exibição parcial/expandida de categorias.
- **CategoryCard**: Exibe informações visuais da categoria (cor / imagem / fontes configuráveis por `capa`).
- **ItemsGrid**: Mostra os itens da categoria selecionada com cálculo dinâmico de colunas.
- **ItemCard**: Apresentação compacta de nome, imagem e preço (inclui lógica de fallback de imagem e estado promocional).
- **PosStore**: Estado observável (MobX) para: categorias, categoria selecionada, filtros (busca e disponibilidade), controle de exibição (`showAllCategories`).

### Fluxo Lógico Simplificado
1. `PosPage` inicializa `CatalogStore` → carrega mock → injeta categorias no `PosStore`.
2. O usuário digita no campo de busca → `PosStore.setSearchTerm` filtra dinamicamente `displayCategories`.
3. Seleção de categoria atualiza `selectedCategory` e renderiza itens relacionados em `ItemsGrid`.
4. Botões "Ver mais" / "Ver menos" alternam `showAllCategories` para controlar truncamento de categorias (máximo de duas linhas antes da expansão).
5. Filtros ativos exibem indicador (_FilterStatusIndicator_) permitindo limpeza rápida.

## 🎨 Layout e UI Limpa
Para garantir consistência entre desktop e mobile:
- Breakpoint único definido em `PosWidgetConstants.desktopBreakpointWidth`.
- Cálculo de colunas: usa largura disponível – espaçamento – largura dos cards – arredondamento seguro.
- Todos os tamanhos (cartões, ícones, fontes, espaçamentos) referenciam constantes.
- Nenhum número mágico permanece disperso no código.

## 🔧 Boas Práticas Adotadas
- Componentização granular para simplificar manutenção.
- Nomes claros e coesos nos widgets e propriedades.
- Separação entre **cálculo de layout** e **renderização visual**.
- Uso de extensões (`context.appColors`, `context.isDesktopWidth`).

## 📈 Próximos Passos Sugeridos
- Unificar `_LoadMoreCard` e `_ShowLessCard` em um único `_ActionCategoryCard` (protótipo possível).
- Cache de imagens para reduzir piscadas em redes lentas.
