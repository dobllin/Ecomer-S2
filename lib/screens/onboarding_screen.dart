import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animationController;
  late AnimationController _particleController;

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      title: 'Discover Amazing Products',
      description: 'Browse through thousands of premium products from top brands worldwide with curated collections just for you.',
      icon: Icons.shopping_cart_outlined,
      gradient: [Color(0xFF333333), Color(0xFF000000)],
      particles: [
        '🛍️', '✨', '🎯', '💎', '🌟'
      ],
    ),
    OnboardingData(
      title: 'Secure Payment',
      description: 'Shop with complete confidence using our bank-grade security, encrypted transactions, and fraud protection.',
      icon: Icons.security_outlined,
      gradient: [Color(0xFF2d2d2d), Color(0xFF000000)],
      particles: [
        '🔒', '💳', '✅', '🛡️', '💯'
      ],
    ),
    OnboardingData(
      title: 'Fast Delivery',
      description: 'Get your orders delivered in record time with real-time tracking and premium packaging.',
      icon: Icons.local_shipping_outlined,
      gradient: [Color(0xFF404040), Color(0xFF1a1a1a)],
      particles: [
        '🚚', '⚡', '📦', '🚀', '⏰'
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _particleController = AnimationController(
      duration: const Duration(milliseconds: 5000),
      vsync: this,
    )..repeat();

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF000000),
              Color(0xFF1a1a1a),
              Color(0xFF000000),
              Color(0xFF0d0d0d),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Floating particles background
              ...List.generate(15, (index) => _buildFloatingEmoji(index, size)),
              
              Column(
                children: [
                  // Enhanced header with progress
                  Container(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Progress indicator
                        Row(
                          children: List.generate(
                            _onboardingData.length,
                            (index) => _buildProgressDot(index),
                          ),
                        ),
                        
                        // Skip button with enhanced styling
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: TextButton(
                            onPressed: _goToHome,
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            ),
                            child: Text(
                              'Skip',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Colors.white70,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Content
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                        _animationController.reset();
                        _animationController.forward();
                      },
                      itemCount: _onboardingData.length,
                      itemBuilder: (context, index) {
                        return _buildOnboardingPage(_onboardingData[index]);
                      },
                    ),
                  ),
                  
                  // Enhanced bottom section
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: Column(
                      children: [
                        // Feature hints
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.1),
                                Colors.grey.withOpacity(0.05),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _getFeatureHint(_currentPage),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Enhanced action button
                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOutCubic,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF333333), Color(0xFF000000)],
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withOpacity(0.2),
                                  blurRadius: 15,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: _currentPage == _onboardingData.length - 1
                                  ? _goToHome
                                  : _nextPage,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _currentPage == _onboardingData.length - 1
                                        ? 'Start Shopping'
                                        : 'Continue',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    _currentPage == _onboardingData.length - 1
                                        ? Icons.shopping_bag_rounded
                                        : Icons.arrow_forward_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(OnboardingData data) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        final slideValue = Tween<double>(begin: 80, end: 0).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOutExpo),
          ),
        );

        final scaleValue = Tween<double>(begin: 0.7, end: 1.0).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.1, 0.9, curve: Curves.elasticOut),
          ),
        );

        final opacityValue = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.0, 0.6, curve: Curves.easeInOutCubic),
          ),
        );

        return Transform.translate(
          offset: Offset(0, slideValue.value),
          child: Opacity(
            opacity: opacityValue.value,
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Enhanced icon container
                  Transform.scale(
                    scale: scaleValue.value,
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.1),
                            Colors.grey.withOpacity(0.05),
                          ],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.1),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Color(0xFF333333), Color(0xFF000000)],
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white24,
                                    blurRadius: 20,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Icon(
                                data.icon,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          // Floating mini particles around icon
                          ...List.generate(6, (index) => _buildMiniParticle(index, data)),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 60),
                  
                  // Enhanced title
                  Text(
                    data.title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      height: 1.2,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Enhanced description
                  Container(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: Text(
                      data.description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.grey[400],
                        height: 1.6,
                        letterSpacing: 0.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProgressDot(int index) {
    final isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 30 : 10,
      height: 10,
      decoration: BoxDecoration(
        gradient: isActive
            ? const LinearGradient(colors: [Colors.white, Colors.grey])
            : null,
        color: isActive ? null : Colors.grey[600],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  Widget _buildFloatingEmoji(int index, Size size) {
    final data = _onboardingData[_currentPage];
    final emoji = data.particles[index % data.particles.length];
    final random = (index * 0.1) % 1;
    final startX = (index * 53) % size.width.toInt();
    final startY = (index * 79) % size.height.toInt();
    
    return AnimatedBuilder(
      animation: _particleController,
      builder: (context, child) {
        final progress = (_particleController.value + random) % 1;
        final x = startX + (80 * progress);
        final y = startY + (60 * progress * (index % 2 == 0 ? 1 : -1));
        final opacity = (1 - progress) * 0.8;
        final scale = 0.5 + (0.5 * (1 - progress));
        
        return Positioned(
          left: x % size.width,
          top: y % size.height,
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity,
              child: Text(
                emoji,
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMiniParticle(int index, OnboardingData data) {
    final angle = (index * 60.0) * (3.14159 / 180);
    final radius = 70.0;
    
    return AnimatedBuilder(
      animation: _particleController,
      builder: (context, child) {
        final rotationOffset = (_particleController.value * 360) * (3.14159 / 180);
        final currentAngle = angle + rotationOffset;
        
        return Positioned(
          left: 80 + radius * math.cos(currentAngle),
          top: 80 + radius * math.sin(currentAngle),
          child: Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Colors.white, Colors.grey]),
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  String _getFeatureHint(int page) {
    switch (page) {
      case 0:
        return '10,000+ Premium Products';
      case 1:
        return '256-bit SSL Encryption';
      case 2:
        return 'Same Day Delivery Available';
      default:
        return '';
    }
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutExpo,
            )),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradient;
  final List<String> particles;

  OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
    required this.gradient,
    required this.particles,
  });
}