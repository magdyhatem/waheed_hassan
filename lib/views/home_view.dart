import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../controllers/favorites/favorites_cubit.dart';
import '../controllers/favorites/favorites_state.dart';
import '../controllers/home/home_cubit.dart';
import '../controllers/home/home_state.dart';
import '../widgets/app_search.dart';
import '../widgets/carousel_dots_indicator.dart';
import '../widgets/category_card.dart';
import '../widgets/circular_icon_button.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/notification_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_header.dart';
import 'all_categories_view.dart';
import 'category_products_view.dart';
import 'favorites_view.dart';
import 'my_cart_view.dart';
import 'my_orders_view.dart';
import 'notifications_view.dart';
import 'product_details_view.dart';
import 'profile/profile_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: const _HomeViewBody(),
    );
  }
}

class _HomeViewBody extends StatelessWidget {
  const _HomeViewBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: (state.currentNavIndex == 1 ||
                  state.currentNavIndex == 2 ||
                  state.currentNavIndex == 3)
              ? null
              : AppBar(
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  titleSpacing: 16,
                  title: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/lobo_text.svg',
                        height: 34,
                        width: 140,
                      ),
                      const Spacer(),
                      CircularIconButton(
                        icon: 'assets/icons/heart.svg',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const FavoritesView(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      NotificationButton(
                        hasNotification: true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotificationsView(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
          body: _buildCurrentTab(context, state, cubit),
          bottomNavigationBar: CustomBottomNavBar(
            currentIndex: state.currentNavIndex,
            onTap: cubit.changeNavIndex,
          ),
        );
      },
    );
  }

  Widget _buildCurrentTab(
    BuildContext context,
    HomeState state,
    HomeCubit cubit,
  ) {
    switch (state.currentNavIndex) {
      case 1:
        return const MyOrdersView();
      case 2:
        return MyCartView(
          onGoShopping: () => cubit.changeNavIndex(0),
        );
      case 3:
        return const ProfileView();
      case 0:
      default:
        return _buildHomeTab(context, state, cubit);
    }
  }

  Widget _buildHomeTab(
    BuildContext context,
    HomeState state,
    HomeCubit cubit,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSearch(
            onFilterTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryProductsView(
                    categoryTitle: 'كل المنتجات',
                  ),
                ),
              );
            },
            onSubmitted: (query) {
              if (query.trim().isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoryProductsView(
                      categoryTitle: 'نتائج البحث',
                      initialQuery: query,
                    ),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset('assets/images/image.png'),
          ),
          const SizedBox(height: 10),
          CarouselDotsIndicator(
            count: 3,
            currentIndex: state.currentBannerIndex,
            onDotTap: cubit.changeBannerIndex,
          ),
          const SizedBox(height: 20),
          SectionHeader(
            title: 'تسوق حسب التصنيف',
            actionText: 'عرض الكل',
            onActionTap: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  pageBuilder: (_, _, _) => const AllCategoriesView(),
                  transitionsBuilder: (_, anim, _, child) {
                    return FadeTransition(
                      opacity: anim,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.06, 0),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: anim,
                            curve: Curves.easeOutCubic,
                          ),
                        ),
                        child: child,
                      ),
                    );
                  },
                  transitionDuration: const Duration(milliseconds: 350),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.8,
            ),
            itemBuilder: (context, index) {
              final category = state.categories[index];
              return CategoryCard(
                category: category,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CategoryProductsView(
                        categoryTitle: category.title,
                      ),
                    ),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'أحدث المنتجات',
            actionText: 'عرض المزيد',
            onActionTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoryProductsView(
                    categoryTitle: 'أحدث المنتجات',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favState) {
              final favCubit = context.read<FavoritesCubit>();
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.64,
                ),
                itemBuilder: (context, index) {
                  final product = state.products[index];
                  final isFavorite = favState.isFavorite(product.id);
                  return ProductCard(
                    product: product,
                    isFavorite: isFavorite,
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
          ),
        ],
      ),
    );
  }
}
