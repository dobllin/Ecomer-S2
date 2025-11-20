import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../providers/wishlist_provider.dart';
import '../models/product.dart';

class WishlistButton extends StatefulWidget {
  final Product product;
  final double size;
  final Color? backgroundColor;
  final bool showAnimation;

  const WishlistButton({
    super.key,
    required this.product,
    this.size = 24,
    this.backgroundColor,
    this.showAnimation = true,
  });

  @override
  State<WishlistButton> createState() => _WishlistButtonState();
}

class _WishlistButtonState extends State<WishlistButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onPressed() {
    final wishlistProvider = Provider.of<WishlistProvider>(context, listen: false);
    final isInWishlist = wishlistProvider.isInWishlist(widget.product.id);

    if (widget.showAnimation) {
      _animationController.forward().then((_) {
        _animationController.reverse();
      });
    }

    wishlistProvider.toggleWishlist(widget.product);

    // Show feedback
    _showFeedback(isInWishlist);
  }

  void _showFeedback(bool wasInWishlist) {
    final message = wasInWishlist
        ? '${widget.product.title} removed from wishlist'
        : '${widget.product.title} added to wishlist';
    
    final icon = wasInWishlist
        ? Icons.favorite_outline
        : Icons.favorite;
    
    final color = wasInWishlist
        ? AppColors.error
        : AppColors.accent;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        final isInWishlist = wishlistProvider.isInWishlist(widget.product.id);
        
        return AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Transform.rotate(
                angle: _rotationAnimation.value,
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.backgroundColor ?? Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _onPressed,
                      borderRadius: BorderRadius.circular(50),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Icon(
                            isInWishlist ? Icons.favorite : Icons.favorite_outline,
                            key: ValueKey(isInWishlist),
                            size: widget.size,
                            color: isInWishlist ? AppColors.error : Colors.grey[600],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class WishlistButtonCompact extends StatelessWidget {
  final Product product;
  final double size;

  const WishlistButtonCompact({
    super.key,
    required this.product,
    this.size = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<WishlistProvider>(
      builder: (context, wishlistProvider, child) {
        final isInWishlist = wishlistProvider.isInWishlist(product.id);
        
        return GestureDetector(
          onTap: () {
            wishlistProvider.toggleWishlist(product);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(4),
            child: Icon(
              isInWishlist ? Icons.favorite : Icons.favorite_outline,
              size: size,
              color: isInWishlist ? AppColors.error : Colors.grey[400],
            ),
          ),
        );
      },
    );
  }
}