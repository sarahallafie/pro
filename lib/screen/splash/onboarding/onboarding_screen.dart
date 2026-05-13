import 'package:flutter/material.dart';
import 'package:my_project1/constants/app_constants.dart';
import 'package:my_project1/main_screen.dart';
import 'package:my_project1/providers/app_state_provider.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreen();
}

class _OnboardingScreen extends State<OnboardingScreen> {
  final PageController _PageController = PageController();
  int _currentpage = 0;

  final List<OnboardingPage> _page = [
    OnboardingPage(
      image: 'assets/images/onboarding1.png',
      title: 'Discover Unique Furniture',
      description: 'Find the perfect pieces to make your home truly yours',
    ),
    OnboardingPage(
      image: 'assets/images/onboarding2.png',
      title: 'Quality & Confort',
      description:
          'Experience Comfort With our high quality furniture selection',
    ),
    OnboardingPage(
      image: 'assets/images/onboarding3.png',
      title: 'Fast Delivery',
      description: 'Get ypur furniture delivered right to your doorstep',
    ),
  ];
  @override
  void dispose() {
    _PageController.dispose();
    super.dispose();
  }

  void _completeOnboarding() async {
    await Provider.of<AppStateProvider>(
      context,
      listen: false,
    ).setOnboardingCpmplete();

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const MainScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  void _onnextpage() {
    if (_currentpage < _page.length - 1) {
      _PageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _PageController,
            itemCount: _page.length,
            onPageChanged: (index) {
              setState(() {
                _currentpage = index;
              });
            },
            itemBuilder: (context, index) {
              return _buildPage(context, _page[index]);
            },
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 16,
            child: TextButton(
              onPressed: _completeOnboarding,
              child: Text(
                'Skip',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      _page.length,
                      (index) => Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _currentpage == index
                              ? AppConstants.primaryColor
                              : Colors.grey[300],
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _onnextpage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppConstants.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(
                          AppConstants.defaultBorderRadius,
                        ),
                      ),
                    ),
                    child: Text(
                      _currentpage == _page.length - 1
                          ? 'Get started '
                          : ' Next',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(BuildContext context, OnboardingPage page) {
    return Container(
      color: const Color(0xfffff3d9),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Image.asset(
            page.image,
            height: 300,
            // height: MediaQuery.of(context).size.height * 0.4,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  page.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  page.description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String image;
  final String title;
  final String description;

  OnboardingPage({
    required this.image,
    required this.title,
    required this.description,
  });
}
