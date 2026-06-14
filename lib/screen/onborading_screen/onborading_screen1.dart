import 'package:doc_bookr/screen/signup_login/signin_screen.dart';
import 'package:doc_bookr/screen/signup_login/signup_screen.dart';
import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  _IntroScreenState createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  final List<_OnboardData> _pages = const [
    _OnboardData(
      image: 'images/image (1).png',
      title: 'Find Trusted Doctors',
      description:
          'Discover verified and highly rated doctors near you. Your health is our top priority.',
      gradient: [Color(0xff0EBE4f), Color(0xff0EBE7F)],
      icon: Icons.search_rounded,
    ),
    _OnboardData(
      image: 'images/image (2).png',
      title: 'Choose the Best',
      description:
          'Browse doctor profiles, read reviews, and pick the specialist that fits your needs.',
      gradient: [Color(0xff00897B), Color(0xff0EBE7F)],
      icon: Icons.verified_user_rounded,
    ),
    _OnboardData(
      image: 'images/image (3).png',
      title: 'Easy Appointments',
      description:
          'Book appointments in seconds and chat directly with your doctor anytime, anywhere.',
      gradient: [Color(0xff0EBE7F), Color(0xff00BCD4)],
      icon: Icons.calendar_today_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;
    final _OnboardData current = _pages[_currentPage];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: current.gradient,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Skip button ──
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: width * 0.05, vertical: height * 0.015),
                  child: _currentPage < _pages.length - 1
                      ? InkWell(
                          onTap: () {
                            _pageController.animateToPage(
                              _pages.length - 1,
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "Skip",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.035,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                ),
              ),

              // ── Page content ──
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (page) {
                    setState(() => _currentPage = page);
                    _animController.reset();
                    _animController.forward();
                  },
                  itemBuilder: (context, index) {
                    return _OnboardPage(
                      data: _pages[index],
                      fadeAnim: _fadeAnim,
                      width: width,
                      height: height,
                    );
                  },
                ),
              ),

              // ── Dots indicator ──
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_pages.length, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    height: 8,
                    width: _currentPage == i ? 28 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == i
                          ? Colors.white
                          : Colors.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  );
                }),
              ),

              SizedBox(height: height * 0.04),

              // ── Buttons ──
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: _currentPage == _pages.length - 1
                    ? Column(
                        children: [
                          // Get Started button
                          InkWell(
                            onTap: () => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SignupScreen()),
                            ),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: double.infinity,
                              height: height * 0.065,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 12,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  "Get Started",
                                  style: TextStyle(
                                    fontSize: width * 0.045,
                                    fontWeight: FontWeight.w800,
                                    color: const Color(0xff0EBE7F),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.016),
                          // Login button
                          InkWell(
                            onTap: () => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SigninScreen()),
                            ),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: double.infinity,
                              height: height * 0.065,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.7),
                                    width: 1.5),
                              ),
                              child: Center(
                                child: Text(
                                  "Already have an account? Login",
                                  style: TextStyle(
                                    fontSize: width * 0.038,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : InkWell(
                        onTap: _goNext,
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          width: double.infinity,
                          height: height * 0.065,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Next",
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xff0EBE7F),
                                ),
                              ),
                              SizedBox(width: width * 0.02),
                              const Icon(Icons.arrow_forward_rounded,
                                  color: Color(0xff0EBE7F)),
                            ],
                          ),
                        ),
                      ),
              ),

              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardData {
  final String image;
  final String title;
  final String description;
  final List<Color> gradient;
  final IconData icon;

  const _OnboardData({
    required this.image,
    required this.title,
    required this.description,
    required this.gradient,
    required this.icon,
  });
}

class _OnboardPage extends StatelessWidget {
  final _OnboardData data;
  final Animation<double> fadeAnim;
  final double width;
  final double height;

  const _OnboardPage({
    required this.data,
    required this.fadeAnim,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnim,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.08),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image container with glassmorphism card
            Container(
              height: height * 0.32,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: Colors.white.withOpacity(0.4)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(data.icon,
                      color: Colors.white.withOpacity(0.6),
                      size: width * 0.08),
                  SizedBox(height: height * 0.01),
                  Image.asset(
                    data.image,
                    height: height * 0.22,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),

            SizedBox(height: height * 0.045),

            // Title
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: width * 0.07,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.3,
                height: 1.2,
              ),
            ),

            SizedBox(height: height * 0.018),

            // Description
            Text(
              data.description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: width * 0.038,
                color: Colors.white.withOpacity(0.85),
                height: 1.6,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
