import 'package:snap_cart/features/shop/models/category_model.dart';

import '../../utils/constants/image_strings.dart';

class TDummyData {
  ///banners

  ///user
  ///cart
  ///order
  ///list of all categories
  static final List<CategoryModel> categories = [
    CategoryModel(id:'1', image: TImages.clothIcon, name: 'Clothes', isFeatured: true),
    CategoryModel (id:'2', image: TImages.accessoriesIcon, name: 'Accessories', isFeatured: true),
    CategoryModel (id:'3',image: TImages.jeweleryIcon, name: 'Jewelery', isFeatured: true),
    CategoryModel(id:'4',image: TImages.cosmeticsIcon, name: 'Cosmetics', isFeatured: true),
    CategoryModel (id:'5',image: TImages.shoeIcon, name: 'Shoes', isFeatured: true),
    CategoryModel (id:'6',image: TImages.winterWearIcon, name:'Winter Wear', isFeatured: true),
    CategoryModel(id:'7', image: TImages. ethnicWear, name: 'Ethnic Wear', isFeatured: true),

    ///--subcategories--
    ///clothes
    CategoryModel(id: '11', image: TImages.clothIcon, name: 'T-Shirts', parentId: '1', isFeatured: false),
    CategoryModel(id: '12', image: TImages.clothIcon, name: 'Jeans', parentId: '1', isFeatured: false),
    CategoryModel(id: '13', image: TImages.clothIcon, name: 'Dresses', parentId: '1', isFeatured: false),

    ///accessories
    CategoryModel(id: '21', image: TImages.accessoriesIcon, name: 'Watches', parentId: '2', isFeatured: false),
    CategoryModel(id: '22', image: TImages.accessoriesIcon, name: 'Sunglasses', parentId: '2', isFeatured: false),

    ///jewelery
    CategoryModel(id: '31', image: TImages.jeweleryIcon, name: 'Earrings', parentId: '3', isFeatured: false),
    CategoryModel(id: '32', image: TImages.jeweleryIcon, name: 'Necklaces', parentId: '3', isFeatured: false),

    ///cosmetics
    CategoryModel(id: '41', image: TImages.cosmeticsIcon, name: 'Lipstick', parentId: '4', isFeatured: false),
    CategoryModel(id: '42', image: TImages.cosmeticsIcon, name: 'Face Cream', parentId: '4', isFeatured: false),

    ///shoes
    CategoryModel(id: '51', image: TImages.shoeIcon, name: 'Sneakers', parentId: '5', isFeatured: false),
    CategoryModel(id: '52', image: TImages.shoeIcon, name: 'Heels', parentId: '5', isFeatured: false),

    ///winter wear
    CategoryModel(id: '61', image: TImages.winterWearIcon, name: 'Jackets', parentId: '6', isFeatured: false),
    CategoryModel(id: '62', image: TImages.winterWearIcon, name: 'Sweaters', parentId: '6', isFeatured: false),

    ///ethnic wear
    CategoryModel(id: '71', image: TImages.ethnicWear, name: 'Sarees', parentId: '7', isFeatured: false),
    CategoryModel(id: '72', image: TImages.ethnicWear, name: 'Kurtis', parentId: '7', isFeatured: false),
  ];



}