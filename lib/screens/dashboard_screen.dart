import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../controllers/product_controller.dart';
import '../controllers/app_controller.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../constants/app_constants.dart';
import '../widgets/product_card.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/bottom_nav_bar.dart';
import 'product_details_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    final AppController appController = Get.find<AppController>();

    return Obx(() {
      switch (appController.currentIndex.value) {
        case 1:
          return const CartScreen();
        case 2:
          return const ProfileScreen();
        default:
          return const _DashboardContent();
      }
    });
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) {
    final ProductController productController = Get.find<ProductController>();
    final AppController appController = Get.find<AppController>();
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          AppConstants.appName,
          style: AppTextStyles.heading2.copyWith(
            color: AppColors.primaryColor,
          ),
        ),
        actions: [
          Obx(() => Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      appController.clearNotifications();
                      Get.snackbar(
                        'Notifications',
                        'No new notifications',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    icon: const Icon(Icons.notifications_outlined),
                  ),
                  if (appController.notificationCount.value > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          appController.notificationCount.value.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              )),
        ],
      ),
      body: Obx(() {
        if (productController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryColor,
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              CustomTextField(
                controller: searchController,
                hintText: 'Search products, brands...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                onChanged: productController.searchProducts,
              ),
              const SizedBox(height: 20),

              // Category Tabs
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: AppConstants.categories.length,
                  itemBuilder: (context, index) {
                    final category = AppConstants.categories[index];
                    final isSelected = productController.selectedCategory.value == category;
                    
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (_) => productController.selectCategory(category),
                        backgroundColor: Colors.white,
                        selectedColor: AppColors.primaryColor.withOpacity(0.1),
                        side: BorderSide(
                          color: isSelected ? AppColors.primaryColor : AppColors.borderColor,
                        ),
                        labelStyle: TextStyle(
                          color: isSelected ? AppColors.primaryColor : AppColors.textSecondary,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Trending Products Carousel
              if (productController.trendingProducts.isNotEmpty) ...[
                Text(
                  'Trending Products',
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: 16),
                CarouselSlider.builder(
                  itemCount: productController.trendingProducts.length,
                  itemBuilder: (context, index, realIndex) {
                    final product = productController.trendingProducts[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      child: ProductCard(
                        product: product,
                        onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
                        onFavoritePressed: () => productController.toggleFavorite(product.id),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    height: 300,
                    enableInfiniteScroll: true,
                    autoPlay: true,
                    autoPlayInterval: const Duration(seconds: 3),
                    enlargeCenterPage: true,
                    viewportFraction: 0.8,
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Favorites Section
              if (productController.favoriteProducts.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Favorites',
                      style: AppTextStyles.heading3,
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('View All'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: productController.favoriteProducts.length,
                    itemBuilder: (context, index) {
                      final product = productController.favoriteProducts[index];
                      return Container(
                        width: 150,
                        margin: const EdgeInsets.only(right: 12),
                        child: ProductCard(
                          product: product,
                          onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
                          onFavoritePressed: () => productController.toggleFavorite(product.id),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // All Products
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Products',
                    style: AppTextStyles.heading3,
                  ),
                  IconButton(
                    onPressed: () {
                      _showFilterBottomSheet(context, productController);
                    },
                    icon: const Icon(Icons.filter_list),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Products Grid
              if (productController.filteredProducts.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: AppColors.textSecondary.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          AppConstants.noProductsFound,
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: productController.filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = productController.filteredProducts[index];
                    return ProductCard(
                      product: product,
                      onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
                      onFavoritePressed: () => productController.toggleFavorite(product.id),
                    );
                  },
                ),
            ],
          ),
        );
      }),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }

  void _showFilterBottomSheet(BuildContext context, ProductController controller) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter Products',
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: 20),
            Text(
              'Filter options will be available in future updates',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                ),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}