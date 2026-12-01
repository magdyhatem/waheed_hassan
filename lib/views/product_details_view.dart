import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../controllers/cart/cart_cubit.dart';
import '../controllers/cart/cart_state.dart';
import '../controllers/favorites/favorites_cubit.dart';
import '../controllers/favorites/favorites_state.dart';
import '../controllers/product_details/product_details_cubit.dart';
import '../controllers/product_details/product_details_state.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import 'category_products_view.dart';
import 'my_cart_view.dart';
import 'suit_measurements_view.dart';

class HomeDetailsTest extends StatelessWidget {
  final ProductModel? product;

  const HomeDetailsTest({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductDetailsCubit(product: product),
      child: const _ProductDetailsViewBody(),
    );
  }
}

typedef ProductDetailsView = HomeDetailsTest;

class _ProductDetailsViewBody extends StatelessWidget {
  const _ProductDetailsViewBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: const _ProductAppBar(),
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProductMainImage(
                    imageUrl:
                        state.productImages[state.selectedImageIndex %
                            state.productImages.length],
                  ),
                  const SizedBox(height: 14),
                  _ProductThumbnailsGallery(
                    images: state.productImages,
                    selectedIndex: state.selectedImageIndex,
                  ),
                  const SizedBox(height: 18),
                  _ProductHeaderInfo(
                    title: state.productTitle,
                    subtitle: state.productSubtitle,
                    rating: state.productRating,
                    reviews: state.productReviews,
                  ),
                  const SizedBox(height: 16),
                  const _FeatureBadges(),
                  const SizedBox(height: 20),
                  const Divider(
                    color: Color(0xFFF3F4F6),
                    height: 1,
                    thickness: 1,
                  ),
                  const SizedBox(height: 16),
                  _ColorSelector(
                    colors: state.colorOptions,
                    selectedIndex: state.selectedColorIndex,
                  ),
                  const SizedBox(height: 20),
                  const Divider(
                    color: Color(0xFFF3F4F6),
                    height: 1,
                    thickness: 1,
                  ),
                  const SizedBox(height: 16),
                  const _DescriptionSection(),
                  const SizedBox(height: 24),
                  _SimilarProductsSection(
                    products: state.similarProducts,
                    favoriteIds: state.favoriteSimilarProducts,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          bottomNavigationBar: _BottomActionBar(
            totalPrice: state.totalPrice,
            totalOriginalPrice: state.totalOriginalPrice,
            quantity: state.quantity,
          ),
        );
      },
    );
  }
}

class _ProductAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ProductAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: _CircleIconButton(
          icon: Icons.arrow_forward_ios_rounded,
          textDirection: TextDirection.ltr,
          onTap: () => Navigator.maybePop(context),
        ),
      ),
      title: const Text(
        'تفاصيل المنتج',
        style: TextStyle(
          color: Color(0xFF111111),
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: BlocBuilder<CartCubit, CartState>(
            builder: (context, cartState) {
              final count = cartState.totalItemsCount;
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  _CircleIconButton(
                    svgAsset: 'assets/icons/shopping-cart.svg',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MyCartView()),
                      );
                    },
                  ),
                  if (count > 0)
                    Positioned(
                      top: -3,
                      left: -3,
                      child: Container(
                        width: 18,
                        height: 18,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Color(0xFF111111),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$count',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ProductMainImage extends StatelessWidget {
  final String imageUrl;

  const _ProductMainImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 352 / 374,
            child: _buildImage(imageUrl),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SuitMeasurementsView(),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE08A1E).withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/icons/Icon.svg',
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 5),
                const Text(
                  'تفصيل على المقاس',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          ),
        ),
      ],
    );
  }
}

class _ProductThumbnailsGallery extends StatelessWidget {
  final List<String> images;
  final int selectedIndex;

  const _ProductThumbnailsGallery({
    required this.images,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();

    return SizedBox(
      height: 76,
      child: Row(
        children: [
          Expanded(
            child: _buildThumbnailItem(
              index: 0,
              child: _buildImage(images[0]),
              cubit: cubit,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildThumbnailItem(
              index: 1,
              child: _buildImage(images.length > 1 ? images[1] : images[0]),
              cubit: cubit,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildThumbnailItem(
              index: 2,
              child: _buildImage(images.length > 2 ? images[2] : images[0]),
              cubit: cubit,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildThumbnailItem(
              index: 3,
              child: _buildCollageThumbnail(images),
              cubit: cubit,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThumbnailItem({
    required int index,
    required Widget child,
    required ProductDetailsCubit cubit,
  }) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () => cubit.selectImage(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF111111) : Colors.transparent,
            width: 2,
          ),
        ),
        child: ClipRRect(borderRadius: BorderRadius.circular(14), child: child),
      ),
    );
  }

  Widget _buildCollageThumbnail(List<String> imgs) {
    final img0 = imgs[0];
    final img1 = imgs.length > 1 ? imgs[1] : img0;
    final img2 = imgs.length > 2 ? imgs[2] : img0;
    final img3 = imgs.length > 3 ? imgs[3] : img0;

    return Stack(
      alignment: Alignment.center,
      children: [
        Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _buildImage(img3)),
                  const SizedBox(width: 1.5),
                  Expanded(child: _buildImage(img0)),
                ],
              ),
            ),
            const SizedBox(height: 1.5),
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _buildImage(img2)),
                  const SizedBox(width: 1.5),
                  Expanded(child: _buildImage(img1)),
                ],
              ),
            ),
          ],
        ),
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.55),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.8),
              width: 1,
            ),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.grid_view_rounded,
            size: 10,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _ProductHeaderInfo extends StatelessWidget {
  final String title;
  final String subtitle;
  final String rating;
  final String reviews;

  const _ProductHeaderInfo({
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          subtitle,
          style: const TextStyle(
            color: Color(0xFFC59A58),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF111827),
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 18),
            const SizedBox(width: 3),
            Text(
              rating,
              style: const TextStyle(
                color: Color(0xFF111827),
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              reviews,
              style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

class _FeatureBadges extends StatelessWidget {
  const _FeatureBadges();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildFeatureCard(
            image: 'assets/icons/quality.svg',
            title: 'جودة عالية',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildFeatureCard(
            image: 'assets/icons/Clip path group.svg',
            title: 'توصيل 3-7 أيام',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildFeatureCard(
            image: 'assets/icons/Clip path.svg',
            title: 'ضمان التفصيل',
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureCard({required String image, required String title}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 22,
            child: SvgPicture.asset(
              image,
              colorFilter: const ColorFilter.mode(
                Color(0xFF374151),
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorSelector extends StatelessWidget {
  final List dynamicColors = const [];
  final dynamic colors;
  final int selectedIndex;

  const _ColorSelector({required this.colors, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();
    final selectedName = colors[selectedIndex].name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'اللون',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: Color(0xFF111827),
              ),
            ),
            Text(
              selectedName,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF6B7280),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(colors.length, (index) {
            final isSelected = selectedIndex == index;
            final color = colors[index].color;

            return GestureDetector(
              onTap: () => cubit.selectColor(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(left: 12),
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: isSelected
                    ? const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 20,
                      )
                    : null,
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _DescriptionSection extends StatelessWidget {
  const _DescriptionSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'الوصف',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'بدلة رجالية كلاسيكية بقصة عصرية أنيقة، مصنوعة من أجود الأقمشة وتُفصل خصيصاً وفقاً لقياساتك التي تدخلها عبر معالج القياسات، مثالية للمناسبات الرسمية والاجتماعات.',
          style: TextStyle(
            fontSize: 12.5,
            height: 1.7,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildFeaturePill('خياطة يدوية'),
            _buildFeaturePill('بطانة حريرية'),
            _buildFeaturePill('قصة سليم فيت'),
          ],
        ),
      ],
    );
  }

  Widget _buildFeaturePill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFC9A961).withValues(alpha: .1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFFC9A961),
        ),
      ),
    );
  }
}

class _SimilarProductsSection extends StatelessWidget {
  final List<ProductModel> products;
  final Set<int> favoriteIds;

  const _SimilarProductsSection({
    required this.products,
    required this.favoriteIds,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                Icon(Icons.auto_awesome, color: Color(0xFFE08A1E), size: 18),
                SizedBox(width: 6),
                Text(
                  'منتجات مشابهة',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CategoryProductsView(
                      categoryTitle: 'منتجات مشابهة',
                    ),
                  ),
                );
              },
              child: const Text(
                'عرض الكل',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 250,
          child: BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favState) {
              final favCubit = context.read<FavoritesCubit>();
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: products.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final product = products[index];
                  final isFav = favState.isFavorite(product.id) ||
                      favoriteIds.contains(product.id);

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => HomeDetailsTest(product: product),
                        ),
                      );
                    },
                    child: Container(
                      width: 165,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFE5E7EB),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(15),
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: double.infinity,
                                    child: _buildImage(product.image),
                                  ),
                                ),
                                Positioned(
                                  top: 8,
                                  left: 8,
                                  child: GestureDetector(
                                    onTap: () =>
                                        favCubit.toggleFavorite(product),
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color:
                                            Colors.white.withValues(alpha: 0.9),
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: Alignment.center,
                                      child: Icon(
                                        isFav
                                            ? Icons.favorite_rounded
                                            : Icons.favorite_border_rounded,
                                        size: 16,
                                        color: isFav
                                            ? const Color(0xFFEF4444)
                                            : const Color(0xFF4B5563),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  product.subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFF9CA3AF),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  product.price,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  final int totalPrice;
  final int totalOriginalPrice;
  final int quantity;

  const _BottomActionBar({
    required this.totalPrice,
    required this.totalOriginalPrice,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();
    final state = cubit.state;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 15,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'السعر الإجمالي',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            '$totalPrice ج.م',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '$totalOriginalPrice ج.م',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF9CA3AF),
                              decoration: TextDecoration.lineThrough,
                              decorationColor: Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                        width: 1.2,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 3,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: cubit.incrementQuantity,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Color(0xFF111111),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text(
                            '$quantity',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF111827),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: cubit.decrementQuantity,
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.remove,
                              color: Color(0xFF111111),
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    final currentProduct =
                        state.currentProduct ??
                        ProductModel(
                          id: 1,
                          title: state.productTitle,
                          subtitle: state.productSubtitle,
                          price: '${state.basePrice} ج.م',
                          rating: state.productRating,
                          reviews: state.productReviews,
                          image:
                              state.productImages[state.selectedImageIndex %
                                  state.productImages.length],
                        );

                    final cartItem = CartItemModel(
                      product: currentProduct,
                      quantity: quantity,
                      selectedColor:
                          state.colorOptions[state.selectedColorIndex].name,
                      selectedSize: '50',
                    );

                    context.read<CartCubit>().addItem(cartItem);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'تمت إضافة "${currentProduct.title}" إلى سلة التسوق',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        backgroundColor: const Color(0xFF111111),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        duration: const Duration(seconds: 2),
                        action: SnackBarAction(
                          label: 'عرض السلة',
                          textColor: Colors.white,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const MyCartView(),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111111),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                          'assets/icons/Icon.svg',
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      const SizedBox(width: 8),
                      const Text(
                        'المتابعة لتحديد القياسات',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildImage(String pathOrUrl) {
  if (pathOrUrl.startsWith('http://') || pathOrUrl.startsWith('https://')) {
    return Image.network(
      pathOrUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xFF1E2022),
        alignment: Alignment.center,
        child: const Icon(
          Icons.broken_image_rounded,
          color: Colors.white54,
          size: 20,
        ),
      ),
    );
  } else {
    return Image.asset(
      pathOrUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xFF1E2022),
        alignment: Alignment.center,
        child: const Icon(
          Icons.broken_image_rounded,
          color: Colors.white54,
          size: 20,
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData? icon;
  final String? svgAsset;
  final TextDirection? textDirection;
  final VoidCallback? onTap;

  const _CircleIconButton({
    this.icon,
    this.svgAsset,
    this.textDirection,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (svgAsset != null) {
      content = SvgPicture.asset(
        svgAsset!,
        width: 18,
        height: 18,
        colorFilter: const ColorFilter.mode(Color(0xFF111111), BlendMode.srcIn),
      );
    } else {
      content = Icon(
        icon,
        size: 18,
        color: const Color(0xFF111111),
        textDirection: textDirection,
      );
    }

    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE6E6E6)),
        ),
        child: content,
      ),
    );
  }
}
