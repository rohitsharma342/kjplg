import 'package:get/get.dart';
import '../models/product.dart';
import '../services/static_data.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  var filteredProducts = <Product>[].obs;
  var favoriteProducts = <Product>[].obs;
  var trendingProducts = <Product>[].obs;
  var selectedCategory = 'All'.obs;
  var searchQuery = ''.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void loadProducts() {
    isLoading.value = true;
    
    // Simulate network delay
    Future.delayed(const Duration(milliseconds: 500), () {
      products.value = StaticData.products;
      filteredProducts.value = products;
      trendingProducts.value = products.take(4).toList();
      updateFavorites();
      isLoading.value = false;
    });
  }

  void searchProducts(String query) {
    searchQuery.value = query;
    filterProducts();
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    filterProducts();
  }

  void filterProducts() {
    var filtered = products.where((product) {
      bool matchesCategory = selectedCategory.value == 'All' || 
                           product.category == selectedCategory.value;
      bool matchesSearch = searchQuery.value.isEmpty ||
                         product.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
                         product.brand.toLowerCase().contains(searchQuery.value.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
    
    filteredProducts.value = filtered;
  }

  void toggleFavorite(String productId) {
    int index = products.indexWhere((p) => p.id == productId);
    if (index != -1) {
      products[index].isFavorite = !products[index].isFavorite;
      products.refresh();
      updateFavorites();
      filterProducts();
    }
  }

  void updateFavorites() {
    favoriteProducts.value = products.where((p) => p.isFavorite).toList();
  }

  Product? getProductById(String id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}