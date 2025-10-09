import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_event.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/home_bloc/home_state.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_bloc.dart';
import 'package:e_commerce/features/home/presentations/bloc/wishlist_bloc/wishlist_state.dart';
import 'package:e_commerce/features/home/domain/entities/product.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale; // localization o`zgarmi qosa shuni ishlatilsin
    return Scaffold(
      appBar: AppBar(title: Text(LocaleKeys.favourites.tr())),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, homeState) {
          if (homeState is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (homeState is HomeError) {
            return Center(child: Text("${LocaleKeys.error.tr()}: ${homeState.message}"));
          }
          if (homeState is! HomeLoaded) {
            return Center(child: Text(LocaleKeys.noProductsLoaded.tr()));
          }

          // Endi wishlist holatini olamiz (wishlistIds)
          return BlocBuilder<WishlistBloc, WishlistState>(
            builder: (context, wishlistState) {
              // UID olish
              final uid = FirebaseAuth.instance.currentUser?.uid;
              if (uid == null) {
                return Center(
                  child: Text(LocaleKeys.pleaseSignInToSeeFavourites.tr()),
                );
              }

              // Agar wishlist hali yuklanmagan bo'lsa - bir marta yuklashni chaqiramiz
              if (!wishlistState.isLoading &&
                  wishlistState.wishlistIds.isEmpty) {
                // build ichida event yuborish; microtask bilan bitta frame ichida yuboradi
                Future.microtask(
                  () => context.read<WishlistBloc>().add(LoadWishlist(uid)),
                );
              }

              // if (wishlistState.isLoading) {
              //   return const Center(child: CircularProgressIndicator());
              // }

              // HomeLoaded ichidagi barcha mahsulotlardan wishlistIds ga moslarini filter qilamiz
              final favorites = homeState.products
                  .where((p) => wishlistState.wishlistIds.contains(p.id))
                  .toList();

              
              if (favorites.isEmpty) {
                return Center(child: Text(LocaleKeys.noFavouritesYet.tr()));
              }
              // Grid yoki List ko'rinishida chiqaramiz — HomePage bilan mos bo'lishi uchun Grid ishlatamiz
              return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.69,
                ),
                itemCount: favorites.length,
                itemBuilder: (context, index) {
                  final product = favorites[index];
                  return InkWell(
                    onTap: () {
                      context.push("/product-detail", extra: product);
                    },
                    child: _FavouriteProductCard(
                      product: product,
                      uid: uid,
                      isInitiallyLiked: true,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

/// Oddiy product card — HomePage dagiga o'xshash, lekin bu yerda yurak tugmasi and wishlist event bor
class _FavouriteProductCard extends StatelessWidget {
  final Product product;
  final String uid;
  final bool isInitiallyLiked;


  const _FavouriteProductCard({
    required this.product,
    required this.uid,
    this.isInitiallyLiked = false,
  });

  @override
  Widget build(BuildContext context) {
    // current liked holatini blocdan olgan holda ko'rsatish yaxshiroq,
    // lekin biz bu card Parent blok filter qilganligi uchun `isInitiallyLiked = true` berildi.
    // Real holatda ikon rangini ham WishlistBloc orqali aniqlash mumkin.
    final isLiked = context.select<WishlistBloc, bool>(
      (bloc) => bloc.state.wishlistIds.contains(product.id),
    );

    return Container(
      margin: const EdgeInsets.all(4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SizedBox(
                  height: 180,
                  width: double.infinity,
                  child: product.images.isNotEmpty
                      ? Image.network(product.images.first, fit: BoxFit.cover)
                      : const SizedBox.shrink(),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: GestureDetector(
                  onTap: () {
                    // isLiked - hozirgi holat; ToggleWishlistEvent posicional konstruktorni ishlatadi:
                    context.read<WishlistBloc>().add(
                      ToggleWishlistEvent(uid, product.id, isLiked),
                    );
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      color: isLiked ? Colors.red : Colors.grey,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            product.name,
            style: const TextStyle(fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            "\$${product.price.toStringAsFixed(2)}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
