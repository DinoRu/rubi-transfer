import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../core/routes/routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _onboardingItems = [
    OnboardingItem(
      imageUrl:
          'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=800',
      title: 'Envoyez de l\'argent\nfacilement',
      description:
          'Transférez de l\'argent de la Russie vers la zone franc CFA en quelques clics',
      color: AppTheme.primaryColor,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
      ),
    ),
    OnboardingItem(
      imageUrl:
          'https://images.unsplash.com/photo-1633265486064-086b219458ec?w=800',
      title: 'Sécurisé et\nfiable',
      description:
          'Vos transactions sont protégées avec un cryptage de niveau bancaire',
      color: AppTheme.successColor,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF10B981), Color(0xFF059669)],
      ),
    ),
    OnboardingItem(
      imageUrl:
          'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800',
      title: 'Transferts\nrapides',
      description:
          'Vos proches reçoivent l\'argent en quelques minutes seulement',
      color: AppTheme.accentColor,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
      ),
    ),
    OnboardingItem(
      imageUrl:
          'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?w=800',
      title: 'Taux compétitifs\net transparents',
      description:
          'Profitez des meilleurs taux du marché avec des frais clairs et sans surprise',
      color: AppTheme.infoColor,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
      ),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _navigateToLogin() {
    context.go(AppRoutes.login);
  }

  void _skipOnboarding() {
    _navigateToLogin();
  }

  void _nextPage() {
    if (_currentPage < _onboardingItems.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _navigateToLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView with Images
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: _onboardingItems.length,
            itemBuilder: (context, index) {
              return OnboardingPage(
                item: _onboardingItems[index],
                currentPage: _currentPage,
                pageIndex: index,
              );
            },
          ),

          // Top Skip Button
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppTheme.spacing16.w,
                vertical: AppTheme.spacing16.h,
              ),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: _skipOnboarding,
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                  child: Text(
                    'Passer',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom Content
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.9),
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: AppTheme.spacing24.w,
                vertical: AppTheme.spacing32.h,
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Page Indicator
                    SmoothPageIndicator(
                      controller: _pageController,
                      count: _onboardingItems.length,
                      effect: ExpandingDotsEffect(
                        activeDotColor: Colors.white,
                        dotColor: Colors.white.withOpacity(0.3),
                        dotHeight: 8.h,
                        dotWidth: 8.w,
                        expansionFactor: 4,
                        spacing: 6.w,
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Next/Start Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: _onboardingItems[_currentPage].color,
                          minimumSize: Size(double.infinity, 56.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _currentPage == _onboardingItems.length - 1
                                  ? 'Commencer'
                                  : 'Suivant',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Icon(
                              _currentPage == _onboardingItems.length - 1
                                  ? Icons.check_circle_rounded
                                  : Icons.arrow_forward_rounded,
                              size: 20.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final OnboardingItem item;
  final int currentPage;
  final int pageIndex;

  const OnboardingPage({
    super.key,
    required this.item,
    required this.currentPage,
    required this.pageIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = currentPage == pageIndex;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Background Image with Parallax Effect
        AnimatedScale(
          scale: isActive ? 1.0 : 1.2,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
          child: CachedNetworkImage(
            imageUrl: item.imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                Container(decoration: BoxDecoration(gradient: item.gradient)),
            errorWidget: (context, url, error) => Image.asset(
              'assets/images/onboarding_1.jpg',
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Gradient Overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                item.color.withOpacity(0.3),
                item.color.withOpacity(0.6),
                Colors.black.withOpacity(0.8),
              ],
            ),
          ),
        ),

        // Content
        SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppTheme.spacing32.w,
              vertical: AppTheme.spacing24.h,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),

                // Animated Title
                AnimatedOpacity(
                  opacity: isActive ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 600),
                  child: AnimatedSlide(
                    offset: isActive ? Offset.zero : const Offset(0, 0.3),
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOut,
                    child: Text(
                      item.title,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        height: 1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.5),
                            offset: const Offset(0, 2),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                SizedBox(height: 24.h),

                // Animated Description
                AnimatedOpacity(
                  opacity: isActive ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 800),
                  child: AnimatedSlide(
                    offset: isActive ? Offset.zero : const Offset(0, 0.3),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24.w,
                        vertical: 16.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        item.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white.withOpacity(0.95),
                          height: 1.5,
                          fontSize: 16.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),

                const Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class OnboardingItem {
  final String imageUrl;
  final String title;
  final String description;
  final Color color;
  final Gradient gradient;

  OnboardingItem({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.color,
    required this.gradient,
  });
}
