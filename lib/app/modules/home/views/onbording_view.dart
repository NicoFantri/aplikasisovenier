import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../appcolor/app_colors.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({Key? key}) : super(key: key);

  @override
  _OnboardingPageState createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (int page) {
          setState(() {
            _currentPage = page;
          });
        },
        children: [
          _buildOnboardingPage(
            pageIndex: 1,
            title: "Choose Products",
            description: "Jelajahi koleksi souvenir unik dan temukan yang paling cocok untukmu.",
            imagePath: "assets/images/mask1.jpg",
          ),
          _buildOnboardingPage(
            pageIndex: 2,
            title: "Make Payment",
            description: "Proses pembayaran cepat dan aman hanya dalam beberapa langkah.",
            imagePath: "assets/images/keychain1.jpg",
          ),
          _buildOnboardingPage(
            pageIndex: 3,
            title: "Get Your Order",
            description: "Duduk santai dan tunggu souvenir pilihanmu datang ke rumah!",
            imagePath: "assets/images/bracelet1.jpg",
          ),
        ],
      ),
    );
  }

  // Halaman onboarding dengan gambar, judul, dan deskripsi
  Widget _buildOnboardingPage({
    required int pageIndex,
    required String title,
    required String description,
    required String imagePath,
  }) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Header dengan indikator halaman dan tombol Skip
          Padding(
            padding: const EdgeInsets.only(top: 48, left: 24, right: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$pageIndex/3",
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                ),
                TextButton(
                  onPressed: () => Get.offAllNamed(Routes.LOGIN),
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Spacing
          const Spacer(flex: 1),

          // Gambar ilustrasi
          Container(
            height: 160,
            width: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Spacing
          const SizedBox(height: 32),

          // Judul
          Text(
            title,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          // Spacing
          const SizedBox(height: 16),

          // Deskripsi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ),

          // Spacing
          const Spacer(flex: 2),

          // Footer dengan indikator dan tombol navigasi
          Padding(
            padding: const EdgeInsets.only(bottom: 48),
            child: _buildNavigation(pageIndex),
          ),
        ],
      ),
    );
  }

  // Navigasi bagian bawah dengan indikator dan tombol
  Widget _buildNavigation(int pageIndex) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Tombol Prev (hanya tampil di halaman 2 dan 3)
          pageIndex > 1
              ? TextButton(
            onPressed: () {
              _pageController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            child: const Text(
              "Prev",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
          )
              : const SizedBox(width: 60),

          // Indikator halaman (dots)
          Row(
            children: List.generate(3, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _currentPage == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppColors.primary
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),

          // Tombol Next atau Get Started
          TextButton(
            onPressed: () {
              if (pageIndex < 3) {
                // Pindah ke halaman berikutnya
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                // Mulai aplikasi dan pergi ke halaman Login
                Get.offAllNamed(Routes.LOGIN);
              }
            },
            child: Text(
              pageIndex < 3 ? "Next" : "Get Started",
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}