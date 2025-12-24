import 'package:get/get.dart';

import '../../../data/repositories/categories/category_repository.dart';
import '../../../data/repositories/product/product_repository.dart';
import '../../../utils/popups/loaders.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  final isLoading = false.obs;
  final _categoryRepository = Get.put(CategoryRepository());
  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  /// -- Load category data
  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;

      final categories = await _categoryRepository.getAllCategories();

      // Debug: Print image paths
      for (var category in categories) {
        print("Category Name: ${category.name}, Image Path: ${category.image}");
      }

      allCategories.assignAll(categories);

      featuredCategories.assignAll(
          allCategories.where((category) =>
          category.isFeatured &&
              category.parentId.isEmpty).take(8).toList());
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// load selected category data
  Future<List<CategoryModel>> getSubCategories(String categoryId) async {
    try {
      final subCategories = await _categoryRepository.getSubCategories(
          categoryId);
      return subCategories;
    } catch (e) {
      TLoaders.errorSnackBar(title: '0h Snap!', message: e.toString());
      return [];
    }
  }

  /// get category or sub category products
  Future<List<ProductModel>> getCategoryProducts({required String categoryId, int limit = 4}) async {
    try{
// Fetch limited (4) products against each subCategory;
    final products = await ProductRepository.instance.getProductsForCategory(
        categoryId: categoryId, limit: limit);
    return products;
  }catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
      return [];
    }

    }
}