import 'package:flutter/material.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const Color green = Color(0xFF0C6034);

  final PageController _controller = PageController();
  int _currentPage = 0;

  // 3 onboarding pages
  final List<Map<String, dynamic>> _pages = [
    {
      'icon': Icons.home_work,
      'title': 'Welcome to Smart Hostel',
      'text':
          'Manage your hostel activities easily with our smart hostel management system.',
    },
    {
      'icon': Icons.restaurant_menu,
      'title': 'Healthy Mess Food',
      'text':
          'Check the daily mess menu, mark your meals and track your mess bills.',
    },
    {
      'icon': Icons.payments,
      'title': 'Easy Payments & Notices',
      'text':
          'Pay hostel fees, raise complaints and get notices in one place.',
    },
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Navigate to Login Screen
  void _finish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            SizedBox(
              height: 48,
              child: Align(
                alignment: Alignment.centerRight,
                child: isLastPage
                    ? null
                    : TextButton(
                        onPressed: () {
                          _controller.animateToPage(
                            _pages.length - 1,
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text(
                          'Skip',
                          style: TextStyle(color: green),
                        ),
                      ),
              ),
            ),

            // Onboarding Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        page['icon'] as IconData,
                        size: 100,
                        color: green,
                      ),
                      const SizedBox(height: 30),
                      Text(
                        page['title'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: green,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          page['text'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Page Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    _currentPage == index
                        ? Icons.circle
                        : Icons.circle_outlined,
                    size: 10,
                    color: green,
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // Next / Get Started Button
            SizedBox(
              width: 300,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (isLastPage) {
                    _finish();
                  } else {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  isLastPage ? 'Get Started' : 'Next',
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}