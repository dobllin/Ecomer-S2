  import 'package:flutter/material.dart';
  import 'package:shared_preferences/shared_preferences.dart';
  import '../models/product.dart';
  import 'dart:convert';

  class WishlistProvider with ChangeNotifier {
    final List<Product> _wishlistItems = [];

    List<Product> get wishlistItems => [..._wishlistItems];

    int get itemCount => _wishlistItems.length;

    bool isInWishlist(int productId) {
      return _wishlistItems.any((product) => product.id == productId);
    }

    Future<void> addToWishlist(Product product) async {
      if (!isInWishlist(product.id)) {
        _wishlistItems.add(product);
        await _saveWishlistToStorage();
        notifyListeners();
      }
    }

    Future<void> removeFromWishlist(int productId) async {
      _wishlistItems.removeWhere((product) => product.id == productId);
      await _saveWishlistToStorage();
      notifyListeners();
    }

    Future<void> toggleWishlist(Product product) async {
      if (isInWishlist(product.id)) {
        await removeFromWishlist(product.id);
      } else {
        await addToWishlist(product);
      }
    }

    Future<void> clearWishlist() async {
      _wishlistItems.clear();
      await _saveWishlistToStorage();
      notifyListeners();
    }

    Future<void> _saveWishlistToStorage() async {
      final prefs = await SharedPreferences.getInstance();
      final wishlistJson = _wishlistItems.map((product) => product.toJson()).toList();
      await prefs.setString('wishlist', json.encode(wishlistJson));
    }

    Future<void> loadWishlistFromStorage() async {
      final prefs = await SharedPreferences.getInstance();
      final wishlistString = prefs.getString('wishlist');
      
      if (wishlistString != null) {
        final List<dynamic> wishlistJson = json.decode(wishlistString);
        _wishlistItems.clear();
        
        for (var item in wishlistJson) {
          try {
            final product = Product.fromJson(item);
            _wishlistItems.add(product);
          } catch (e) {
            // Handle any parsing errors gracefully
            print('Error loading wishlist item: $e');
          }
        }
        
        notifyListeners();
      }
    }
  }