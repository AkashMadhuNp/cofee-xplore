import 'package:cofee_explorer/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class ProfessionalOnboardingScreen extends StatefulWidget {
  const ProfessionalOnboardingScreen({super.key});

  @override
  State<ProfessionalOnboardingScreen> createState() => _ProfessionalOnboardingScreenState();
}

class _ProfessionalOnboardingScreenState extends State<ProfessionalOnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  int _currentPage = 0;
  bool _showGetStarted = false;

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      title: "Welcome to Coffee World",
      subtitle: "Discover the perfect cup for every moment",
      description: "Explore our premium collection of artisanal coffee beans sourced from the finest farms around the world.",
      lottieAsset: "assets/coffee time loading.json",
    ),
    OnboardingData(
      title: "Premium Quality",
      subtitle: "Crafted with passion and expertise",
      description: "Each bean is carefully selected and roasted to perfection, ensuring you get the best coffee experience every time.",
      lottieAsset: "assets/coffee time loading.json",
    ),
    OnboardingData(
      title: "Fast Delivery",
      subtitle: "Fresh coffee delivered to your door",
      description: "Get your favorite coffee delivered quickly and safely, maintaining the freshness you deserve.",
      lottieAsset: "assets/coffee time loading.json",
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    // Start initial animations
    Future.delayed(const Duration(milliseconds: 300), () {
      _fadeController.forward();
      _slideController.forward();
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
      _showGetStarted = page == _onboardingData.length - 1;
    });
    
    // Reset and replay animations for new page
    _fadeController.reset();
    _slideController.reset();
    Future.delayed(const Duration(milliseconds: 100), () {
      _fadeController.forward();
      _slideController.forward();
    });
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _getStarted();
    }
  }

  void _skipOnboarding() {
    _pageController.animateToPage(
      _onboardingData.length - 1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _getStarted() {
    // Navigate to main app
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => SplashScreen(),));
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;
    final isSmallScreen = screenHeight < 600;
    final isMediumScreen = screenHeight < 800;
    
    // Responsive dimensions
    final horizontalPadding = screenWidth * 0.08; // 8% of screen width
    final skipButtonPadding = screenWidth * 0.05; // 5% of screen width
    final bottomPadding = screenHeight * 0.04; // 4% of screen height
    
    // Animation container size - responsive
    final animationSize = isSmallScreen 
        ? screenWidth * 0.6 
        : isMediumScreen 
            ? screenWidth * 0.65 
            : screenWidth * 0.7;
    
    // Font sizes - responsive
    final titleFontSize = isSmallScreen ? 24.0 : isMediumScreen ? 28.0 : 32.0;
    final subtitleFontSize = isSmallScreen ? 16.0 : isMediumScreen ? 17.0 : 18.0;
    final descriptionFontSize = isSmallScreen ? 14.0 : isMediumScreen ? 15.0 : 16.0;
    
    // Spacing - responsive
    final titleSpacing = isSmallScreen ? 30.0 : isMediumScreen ? 40.0 : 50.0;
    final subtitleSpacing = isSmallScreen ? 12.0 : isMediumScreen ? 14.0 : 16.0;
    final descriptionSpacing = isSmallScreen ? 16.0 : isMediumScreen ? 20.0 : 24.0;
    final bottomSpacing = isSmallScreen ? 20.0 : isMediumScreen ? 30.0 : 40.0;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary, // Rich coffee brown
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            if (!_showGetStarted)
              Padding(
                padding: EdgeInsets.all(skipButtonPadding),
                child: Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: _skipOnboarding,
                    child: Text(
                      'Skip',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFD4A574), // Gold accent
                        fontSize: subtitleFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            
            // Main content - Use Flexible instead of Expanded for better overflow handling
            Flexible(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: screenHeight - 
                                  (kToolbarHeight + 
                                   MediaQuery.of(context).padding.top + 
                                   MediaQuery.of(context).padding.bottom + 
                                   140), // Account for skip button and bottom section
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Lottie Animation
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Container(
                                height: animationSize,
                                width: animationSize,
                                constraints: BoxConstraints(
                                  maxHeight: screenHeight * 0.35, // Max 35% of screen height
                                  maxWidth: screenWidth * 0.8,   // Max 80% of screen width
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Lottie.asset(
                                  _onboardingData[index].lottieAsset,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: titleSpacing),
                          
                          // Title
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Text(
                                _onboardingData[index].title,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: titleFontSize,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFFF5E6D3), // Cream color
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: subtitleSpacing),
                          
                          // Subtitle
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Text(
                                _onboardingData[index].subtitle,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize: subtitleFontSize,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFFD4A574), // Gold accent
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: descriptionSpacing),
                          
                          // Description
                          FadeTransition(
                            opacity: _fadeAnimation,
                            child: SlideTransition(
                              position: _slideAnimation,
                              child: Text(
                                _onboardingData[index].description,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize: descriptionFontSize,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFFB8A082), // Light brown
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Bottom section with indicators and button
            Container(
              padding: EdgeInsets.all(bottomPadding),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? const Color(0xFFD4A574) // Gold accent
                              : const Color(0xFF5A4037), // Dark brown
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: bottomSpacing),
                  
                  // Action button
                  SizedBox(
                    width: double.infinity,
                    height: isSmallScreen ? 48 : 56,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4A574), // Gold accent
                        foregroundColor: const Color(0xFF2C1810), // Dark text
                        elevation: 8,
                        shadowColor: const Color(0xFFD4A574).withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(isSmallScreen ? 24 : 28),
                        ),
                      ),
                      child: Text(
                        _showGetStarted ? 'Get Started' : 'Next',
                        style: GoogleFonts.poppins(
                          fontSize: subtitleFontSize,
                          fontWeight: FontWeight.w600,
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
  }
}

class OnboardingData {
  final String title;
  final String subtitle;
  final String description;
  final String lottieAsset;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.lottieAsset,
  });
}