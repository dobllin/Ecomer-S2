import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import '../config/app_colors.dart';
import '../providers/product_provider.dart';
import '../providers/wishlist_provider.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_bottom_nav.dart';
import '../widgets/product_card.dart';
import '../widgets/category_chip.dart';
import 'cart_screen.dart';
import 'wishlist_screen.dart';
import 'product_detail_screen.dart';

class CarouselItem {
  final String title;
  final String subtitle;
  final String description;
  final String buttonText;
  final List<Color> gradientColors;
  final VoidCallback? onTap;

  CarouselItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.buttonText,
    required this.gradientColors,
    this.onTap,
  });
}

class SmartCarousel extends StatefulWidget {
  final List<CarouselItem> items;
  final Duration autoPlayDuration;
  final Duration animationDuration;
  final bool enableAutoPlay;
  final double height;

  const SmartCarousel({
    super.key,
    required this.items,
    this.autoPlayDuration = const Duration(seconds: 4),
    this.animationDuration = const Duration(milliseconds: 300),
    this.enableAutoPlay = true,
    this.height = 160, // Reduced height
  });

  @override
  State<SmartCarousel> createState() => _SmartCarouselState();
}

class _SmartCarouselState extends State<SmartCarousel> {
  late PageController _pageController;
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    if (widget.enableAutoPlay) {
      _startAutoPlay();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(widget.autoPlayDuration, (timer) {
      if (_currentIndex < widget.items.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentIndex,
          duration: widget.animationDuration,
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _stopAutoPlay() {
    _timer?.cancel();
  }

  void _resumeAutoPlay() {
    if (widget.enableAutoPlay) {
      _startAutoPlay();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // Reduced margin
      height: widget.height,
      child: Stack(
        children: [
          // Carousel
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final item = widget.items[index];
              return GestureDetector(
                onTap: item.onTap,
                onTapDown: (_) => _stopAutoPlay(),
                onTapUp: (_) => _resumeAutoPlay(),
                onTapCancel: () => _resumeAutoPlay(),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16), // Reduced border radius
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: item.gradientColors,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: item.gradientColors.first.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Background pattern
                      Positioned.fill(
                        child: CustomPaint(
                          painter: BackgroundPatternPainter(),
                        ),
                      ),
                      // Content
                      Padding(
                        padding: const EdgeInsets.all(20), // Reduced padding
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                item.title,
                                style: Theme.of(context).textTheme.labelMedium?.copyWith( // Reduced text size
                                  color: Colors.white.withOpacity(0.9),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8), // Reduced spacing
                            Text(
                              item.subtitle,
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith( // Reduced text size
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item.description,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith( // Reduced text size
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 12), // Reduced spacing
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: item.onTap,
                                  borderRadius: BorderRadius.circular(12),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 8, // Reduced padding
                                    ),
                                    child: Text(
                                      item.buttonText,
                                      style: Theme.of(context).textTheme.labelMedium?.copyWith( // Reduced text size
                                        color: item.gradientColors.first,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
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
          ),
          
          // Page Indicators
          Positioned(
            bottom: 12, // Adjusted position
            right: 16,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                widget.items.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  width: _currentIndex == index ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: _currentIndex == index
                        ? Colors.white
                        : Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BackgroundPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    // Draw circles pattern
    for (int i = 0; i < 3; i++) {
      canvas.drawCircle(
        Offset(size.width - 40 + (i * 25), 40 + (i * 15)),
        15 - (i * 3),
        paint,
      );
    }
    
    // Draw additional decorative elements
    final path = Path();
    path.moveTo(size.width - 80, 0);
    path.quadraticBezierTo(size.width - 40, 40, size.width, 0);
    path.lineTo(size.width, 80);
    path.quadraticBezierTo(size.width - 25, 60, size.width - 50, 100);
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final productProvider = Provider.of<ProductProvider>(context, listen: false);
      final wishlistProvider = Provider.of<WishlistProvider>(context, listen: false);
      
      if (productProvider.products.isEmpty) {
        productProvider.fetchProducts();
        productProvider.fetchCategories();
      }
      
      // Load wishlist from storage
      wishlistProvider.loadWishlistFromStorage();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeContent(),
          const WishlistScreen(),
          const CartScreen(),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildHomeContent() {
    return Consumer<ProductProvider>(
      builder: (context, productProvider, child) {
        if (productProvider.isLoading) {
          return _buildLoadingGrid();
        }

        if (productProvider.error.isNotEmpty) {
          return _buildErrorWidget(productProvider.error);
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Smart Carousel Banner
              _buildSmartCarousel(),
              
              // Categories
              _buildCategoriesSection(productProvider),
              
              // Products Grid
              _buildProductsGrid(productProvider),
              
              // Add bottom padding to prevent overflow
              const SizedBox(height: 100),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSmartCarousel() {
    final carouselItems = [
      CarouselItem(
        title: 'Special Offer',
        subtitle: 'Up to 50% Off',
        description: 'On selected premium items',
        buttonText: 'Shop Now',
        gradientColors: [
          AppColors.accent,
          AppColors.secondary,
        ],
        onTap: () {
          // Navigate to offers page
        },
      ),
      CarouselItem(
        title: 'New Arrival',
        subtitle: 'Fresh Collections',
        description: 'Discover the latest trends',
        buttonText: 'Explore',
        gradientColors: [
          const Color(0xFF667eea),
          const Color(0xFF764ba2),
        ],
        onTap: () {
          // Navigate to new arrivals
        },
      ),
      CarouselItem(
        title: 'Free Shipping',
        subtitle: 'Orders Over \$50',
        description: 'Fast & reliable delivery',
        buttonText: 'Learn More',
        gradientColors: [
          const Color(0xFF11998e),
          const Color(0xFF38ef7d),
        ],
        onTap: () {
          // Navigate to shipping info
        },
      ),
      CarouselItem(
        title: 'Member Exclusive',
        subtitle: '20% Extra Off',
        description: 'Join our loyalty program',
        buttonText: 'Join Now',
        gradientColors: [
          const Color(0xFFfc466b),
          const Color(0xFF3f5efb),
        ],
        onTap: () {
          // Navigate to membership
        },
      ),
    ];

    return SmartCarousel(
      items: carouselItems,
      height: 160, // Reduced height
      autoPlayDuration: const Duration(seconds: 5),
      animationDuration: const Duration(milliseconds: 400),
      enableAutoPlay: true,
    );
  }

  Widget _buildCategoriesSection(ProductProvider productProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Categories',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 38, // Reduced height
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            physics: const BouncingScrollPhysics(),
            itemCount: productProvider.categories.length,
            itemBuilder: (context, index) {
              final category = productProvider.categories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CategoryChip(
                  label: _formatCategoryName(category),
                  isSelected: productProvider.selectedCategory == category,
                  onTap: () => productProvider.setSelectedCategory(category),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildProductsGrid(ProductProvider productProvider) {
    final products = productProvider.filteredProducts;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16,),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7, // Slightly adjusted aspect ratio
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            product: product,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductDetailScreen(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildLoadingGrid() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Loading carousel placeholder
          Container(
            margin: const EdgeInsets.all(16),
            height: 160,
            decoration: BoxDecoration(
              color: AppColors.grey200,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          
          // Loading categories placeholder
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 80,
                  decoration: BoxDecoration(
                    color: AppColors.grey200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Loading products grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppColors.grey200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Provider.of<ProductProvider>(context, listen: false).fetchProducts();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  // Fixed category name formatting
  String _formatCategoryName(String category) {
    if (category.toLowerCase() == 'all') return 'All';
    
    // Handle categories that might have concatenated text
    if (category.contains('electronics') || category.contains('ELECTRONICS')) {
      return 'Electronics';
    }
    if (category.contains('jewelery') || category.contains('JEWELERY')) {
      return 'Jewelry';
    }
    if (category.contains('clothing') || category.contains('CLOTHING')) {
      return 'Clothing';
    }
    
    // General formatting for other categories
    return category
        .toLowerCase()
        .split(' ')
        .map((word) => word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : '')
        .join(' ')
        .trim();
  }
}