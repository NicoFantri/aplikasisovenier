import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../appcolor/app_colors.dart';
import '../controllers/auth_controller.dart';
import '../model/auth_service.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int _selectedNavIndex = 3; // Set to 3 for Profile tab
  bool _isScrolled = false;
  final _scrollController = ScrollController();
  late final AuthService _authService;
  late final AuthController _authController;

  // Create observable variables for user data
  final Rx<String?> userName = Rx<String?>(null);
  final Rx<String?> userEmail = Rx<String?>(null);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    // Initialize services safely
    try {
      _authService = Get.find<AuthService>();
    } catch (e) {
      // If AuthService is not registered, create and put it
      _authService = AuthService();
      Get.put(_authService);
    }

    try {
      _authController = Get.find<AuthController>();
    } catch (e) {
      // If AuthController is not registered, create and put it
      _authController = AuthController();
      Get.put(_authController);
    }

    // Load user data immediately
    _loadUserData();

    // Listen to auth state changes
    _authService.userStream.listen((user) {
      _loadUserData();
    });
  }

  // Load user data from Firebase
  void _loadUserData() {
    final user = _authService.user;
    if (user != null) {
      // Set user name and email
      userName.value = user.displayName;
      userEmail.value = user.email;
    } else {
      // Clear user data if not logged in
      userName.value = null;
      userEmail.value = null;
    }
  }

  void _onScroll() {
    if (_scrollController.offset > 0 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 0 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Get user initials for the avatar
  String getUserInitials() {
    final user = _authService.user;

    // Check if user is null
    if (user == null) {
      return '?';
    }

    // If display name exists and is not empty, use it
    if (user.displayName != null && user.displayName!.isNotEmpty) {
      final nameParts = user.displayName!.split(' ');
      if (nameParts.length > 1) {
        // Return first letter of first and last name
        return '${nameParts.first[0]}${nameParts.last[0]}'.toUpperCase();
      } else {
        // Return first letter of name
        return nameParts.first[0].toUpperCase();
      }
    }

    // If email exists, use first letter of email
    if (user.email != null && user.email!.isNotEmpty) {
      return user.email![0].toUpperCase();
    }

    // If no display name or email, return question mark
    return '?';
  }

  // Get user name with proper fallback
  String getUserName() {
    final user = _authService.user;

    // If display name exists and is not empty, use it
    if (user?.displayName != null && user!.displayName!.isNotEmpty) {
      return user.displayName!;
    }

    // If email exists, use email without domain as name
    if (user?.email != null && user!.email!.isNotEmpty) {
      // Extract username portion from email (before @)
      final emailName = user.email!.split('@')[0];
      // Capitalize first letter and replace dots/underscores with spaces
      return emailName
          .replaceAll('.', ' ')
          .replaceAll('_', ' ')
          .split(' ')
          .map((word) => word.isNotEmpty
          ? '${word[0].toUpperCase()}${word.substring(1)}'
          : '')
          .join(' ');
    }

    // Default fallback
    return 'User';
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeaderSection(),
              Expanded(
                child: Stack(
                  children: [
                    _buildMainContent(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: _isScrolled
            ? [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ]
            : [],
      ),
      child: _buildHeader(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'My Profile',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.5,
            ),
          ),
          Row(
            children: [
              _buildHeaderButton(Icons.edit_rounded, () {
                // Handle edit profile
              }),
              const SizedBox(width: 12),
              _buildHeaderButton(Icons.settings_rounded, () {
                // Handle settings
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.cardBackground,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppColors.primary,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return ListView(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
      children: [
        _buildProfileCard(),
        const SizedBox(height: 24),
        _buildSectionTitle('Account Settings'),
        _buildSettingsCard(),
        const SizedBox(height: 24),
        _buildSectionTitle('My Activities'),
        _buildActivitiesCard(),
        const SizedBox(height: 24),
        _buildSectionTitle('Help & Support'),
        _buildSupportCard(),
        const SizedBox(height: 24),
        _buildLogoutButton(),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Obx(() {
      // Get user name and email with proper fallbacks
      final displayName = userName.value != null && userName.value!.isNotEmpty
          ? userName.value!
          : getUserName();

      final email = userEmail.value ?? 'No email provided';

      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildProfileImage(),
            const SizedBox(height: 16),
            Text(
              displayName,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              email,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            _buildProfileStats(),
          ],
        ),
      );
    });
  }

  Widget _buildProfileImage() {
    return Obx(() {
      final initials = getUserInitials();

      return Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
              border: Border.all(
                color: AppColors.cardBackground,
                width: 4,
              ),
            ),
            child: Center(
              child: Text(
                initials,
                style: TextStyle(
                  color: AppColors.cardBackground,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.cardBackground,
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.camera_alt_rounded,
                color: AppColors.cardBackground,
                size: 14,
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildProfileStats() {
    final stats = [
      {'icon': Icons.shopping_bag_rounded, 'count': '0', 'label': 'Orders'},
      {'icon': Icons.redeem_rounded, 'count': '0', 'label': 'Vouchers'},
      {'icon': Icons.favorite_rounded, 'count': '0', 'label': 'Wishlist'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: stats.map((stat) {
        return Expanded(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  stat['icon'] as IconData,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                stat['count'] as String,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                stat['label'] as String,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4.0),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSettingsCard() {
    final settings = [
      {'icon': Icons.person_rounded, 'title': 'Personal Information', 'subtitle': 'Manage your personal details'},
      {'icon': Icons.lock_rounded, 'title': 'Security', 'subtitle': 'Password and authentication'},
      {'icon': Icons.notifications_rounded, 'title': 'Notifications', 'subtitle': 'Customize your alerts'},
    ];

    return _buildCardWithItems(settings);
  }

  Widget _buildActivitiesCard() {
    final activities = [
      {'icon': Icons.shopping_bag_outlined, 'title': 'My Orders', 'subtitle': 'Track and manage your purchases'},
      {'icon': Icons.favorite_outline_rounded, 'title': 'Wishlist', 'subtitle': 'Products you\'ve saved'},
      {'icon': Icons.rate_review_outlined, 'title': 'Reviews', 'subtitle': 'Your product ratings and reviews'},
    ];

    return _buildCardWithItems(activities);
  }

  Widget _buildSupportCard() {
    final support = [
      {'icon': Icons.help_outline_rounded, 'title': 'FAQ', 'subtitle': 'Frequently asked questions'},
      {'icon': Icons.headset_mic_rounded, 'title': 'Contact Us', 'subtitle': 'Get in touch with our support team'},
      {'icon': Icons.policy_rounded, 'title': 'Terms & Policies', 'subtitle': 'Privacy and user agreements'},
    ];

    return _buildCardWithItems(support);
  }

  Widget _buildCardWithItems(List<Map<String, dynamic>> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: items.length,
        separatorBuilder: (context, index) => Divider(
          color: AppColors.divider,
          height: 1,
          indent: 16,
          endIndent: 16,
        ),
        itemBuilder: (context, index) {
          final item = items[index];
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                // Handle item tap
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'] as String,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['subtitle'] as String,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppColors.textSecondary,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ElevatedButton(
        onPressed: () {
          // First sign out from Firebase
          _authService.signOut().then((_) {
            // Then call the AuthController's logout method
            _authController.logout();
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.cardBackground,
          foregroundColor: Colors.red.shade600,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.red.shade200),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.logout_rounded,
              color: Colors.red.shade600,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'Log Out',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.red.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

}