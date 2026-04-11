import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_theme.dart';
import 'auth_screen.dart';
import '../data/auth_service.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() => isLastPage = index == 2);
            },
            children: const [
              OnboardingPage(
                imageUrl: 'assets/images/onboarding_1.webp', // Luxury Candles
                title: 'Luxury Candles',
                subtitle: 'Discover captivating scents with our exquisite candles.',
              ),
              OnboardingPage(
                imageUrl: 'assets/images/onboarding_2.webp', // Exquisite Jewellery
                title: 'Exquisite Jewellery',
                subtitle: 'Adorn yourself with our stunning jewellery pieces.',
              ),
              OnboardingPage(
                imageUrl: 'assets/images/onboarding_3.webp', // Premium Gifts
                title: 'Premium Gifts',
                subtitle: 'Explore beautifully curated gifts for every occasion.',
              ),
            ],
          ),
          Positioned(
            bottom: 50,
            left: 30,
            right: 30,
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _controller,
                  count: 3,
                  effect: ExpandingDotsEffect(
                    activeDotColor: AppTheme.primaryGold,
                    dotColor: isDarkMode ? Colors.white24 : Colors.black12,
                    dotHeight: 5,
                    dotWidth: 5,
                    expansionFactor: 3,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isLastPage) {
                        WidgetsBinding.instance.addPostFrameCallback((_) async {
                          if (mounted) {
                            await AuthService.setSeenOnboarding();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const AuthScreen()),
                            );
                          }
                        });

                      } else {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isLastPage ? AppTheme.primaryGold : (isDarkMode ? Colors.white10 : Colors.black12),
                      foregroundColor: isLastPage 
                          ? (isDarkMode ? Colors.black : Colors.white) 
                          : (isDarkMode ? Colors.white : Colors.black),
                    ),
                    child: Text(
                      isLastPage ? 'GET STARTED' : 'CONTINUE',
                      style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                if (!isLastPage)
                  TextButton(
                    onPressed: () => _controller.jumpToPage(2),
                    child: Text(
                      'SKIP', 
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
                    ),
                  )
                else
                  const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;

  const OnboardingPage({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Image.asset(
            'assets/images/3boxes_logo.png',
            height: 80,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.35,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Decorative Background Glow
                Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryGold.withOpacity(0.12),
                        blurRadius: 80,
                        spreadRadius: 10,
                      ),
                    ],
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.primaryGold.withOpacity(0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Opacity(
                      opacity: 0.15,
                      child: Image.asset(
                        'assets/images/3boxes_logo.png',
                        width: 200,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(seconds: 3),
                  curve: Curves.easeInOutSine,
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, 15 * (1.0 - (2.0 * value - 1.0).abs())),
                      child: child,
                    );
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.asset(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.card_giftcard,
                            size: 80,
                            color: AppTheme.primaryGold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: 22,
              letterSpacing: 0.5,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
