import 'package:e_commerce/features/home/data/datasources/home_remote_data_source.dart';
import 'package:e_commerce/features/home/data/models/cart_item_model.dart';
import 'package:e_commerce/features/home/domain/entities/cart_item.dart';

import '../../domain/entities/product.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/banner.dart';
import '../../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remote;

  HomeRepositoryImpl(this.remote);

  @override
  Future<List<Product>> getProducts() => remote.getProducts();

  @override
  Future<List<Category>> getCategories() => remote.getCategories();

  @override
  Future<List<BannerEntity>> getBanners() => remote.getBanners();

  //Wishlist
  @override
  Future<List<String>> getWishlist(String uid) => remote.getWishlist(uid);

  @override
  Future<void> addToWishlist(String uid, String productId) =>
      remote.addToWishlist(uid, productId);

  @override
  Future<void> removeFromWishlist(String uid, String productId) =>
      remote.removeFromWishlist(uid, productId);

  //Cart
  
  @override
  Future<List<CartItem>> getCart(String uid)async{
    final models = await remote.getCart(uid);
final entities = models.map((m) => CartItem(
  id: m.id,
  productId: m.productId,
  name: m.name,
  imageUrl: m.imageUrl,
  price: m.price,
  qty: m.qty,
  variant: m.variant,
  addedAt: m.addedAt,
)).toList();

return entities;
  }

  @override
  Future<void> addToCart(String uid, CartItem item) {
    final model = CartItemModel(
      id: item.id,
      productId: item.productId,
      name: item.name,
      imageUrl: item.imageUrl,
      price: item.price,
      qty: item.qty,
      variant: item.variant,
      addedAt: item.addedAt,
    );
    return remote.addToCart(uid, model);
  }

  @override
  Future<void> removeFromCart(String uid, String cartItemId) =>
      remote.removeFromCart(uid, cartItemId);

  @override
  Future<void> updateQuantity(String uid, String cartItemId, int qty) =>
      remote.updateQuantity(uid, cartItemId, qty);

  @override
  Future<void> clearCart(String uid) => remote.clearCart(uid);

  @override
  Future<Product?> getProductById(String productId) async {
    final model = await remote.getProductById(productId);
    return model;
  }

}
