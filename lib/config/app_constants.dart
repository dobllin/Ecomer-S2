class AppConstants {
  // API Constants
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/products/categories';
  
  // App Constants
  static const String appName = 'GoShop';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Your Premium Shopping Experience';
  
  // Storage Keys
  static const String cartKey = 'cart_items';
  static const String wishlistKey = 'wishlist_items';
  static const String userKey = 'user_data';
  
  // Animation Durations
  static const int splashDuration = 2000;
  static const int animationDuration = 300;
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double cardRadius = 12.0;
  static const double buttonRadius = 8.0;
  
  // Placeholder Texts
  static const String noProductsMessage = 'No products found';
  static const String noInternetMessage = 'Please check your internet connection';
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
}
