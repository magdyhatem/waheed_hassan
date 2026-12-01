import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../controllers/category_products/category_products_cubit.dart';
import '../controllers/category_products/category_products_state.dart';
import '../controllers/favorites/favorites_cubit.dart';
import '../controllers/favorites/favorites_state.dart';
import '../widgets/app_search.dart';
import '../widgets/product_card.dart';
import 'product_details_view.dart';

class CategoryProductsView extends StatelessWidget {
  final String categoryTitle;
  final String initialQuery;

  const CategoryProductsView({
    super.key,
    required this.categoryTitle,
    this.initialQuery = '',
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoryProductsCubit(initialQuery: initialQuery),
      child: _CategoryProductsBody(categoryTitle: categoryTitle),
    );
  }
}

class _CategoryProductsBody extends StatelessWidget {
  final String categoryTitle;

  const _CategoryProductsBody({required this.categoryTitle});

  void _showFilterSheet(BuildContext context) {
    final cubit = context.read<CategoryProductsCubit>();
    final currentState = cubit.state;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        double maxPrice = currentState.maxPrice;
        String selectedSubCategory = currentState.selectedSubCategory;
        String selectedSize = currentState.selectedSize;

        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'تصفية النتائج',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'النوع',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: ['الكل', 'رسمي', 'كاجوال', 'سهرة'].map((type) {
                      final isSelected = selectedSubCategory == type;
                      return ChoiceChip(
                        label: Text(type),
                        selected: isSelected,
                        selectedColor: const Color(0xFF111111),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF111827),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        onSelected: (_) {
                          setSheetState(() => selectedSubCategory = type);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'السعر الأقصى',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '${maxPrice.toInt()} ج.م',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: maxPrice,
                    min: 1000,
                    max: 6000,
                    divisions: 10,
                    activeColor: const Color(0xFF111111),
                    onChanged: (val) {
                      setSheetState(() => maxPrice = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'المقاس',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: ['48', '50', '52', '54', '56'].map((size) {
                      final isSelected = selectedSize == size;
                      return ChoiceChip(
                        label: Text(size),
                        selected: isSelected,
                        selectedColor: const Color(0xFF111111),
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF111827),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                        onSelected: (_) {
                          setSheetState(() => selectedSize = size);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        cubit.applyFilter(
                          subCategory: selectedSubCategory,
                          maxPrice: maxPrice,
                          size: selectedSize,
                        );
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تم تطبيق الفلتر بنجاح'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF111111),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'تطبيق الفلتر',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoryProductsCubit>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          categoryTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InkWell(
              onTap: () => Navigator.maybePop(context),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  'assets/icons/arrow-left.svg',
                  width: 18,
                  height: 18,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: AppSearch(
              hintText: 'البحث في $categoryTitle...',
              onChanged: cubit.searchProducts,
              onSubmitted: cubit.searchProducts,
              onFilterTap: () => _showFilterSheet(context),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
              builder: (context, state) {
                if (state.filteredProducts.isEmpty) {
                  return const Center(
                    child: Text(
                      'لا توجد منتجات مطابقة للبحث',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  );
                }

                return BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, favState) {
                    final favCubit = context.read<FavoritesCubit>();
                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.filteredProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.64,
                      ),
                      itemBuilder: (context, index) {
                        final product = state.filteredProducts[index];
                        final isFav = favState.isFavorite(product.id);
                        return ProductCard(
                          product: product,
                          isFavorite: isFav,
                          onFavoriteTap: () => favCubit.toggleFavorite(product),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HomeDetailsTest(product: product),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
