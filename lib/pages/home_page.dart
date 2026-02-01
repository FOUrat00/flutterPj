import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/property.dart';
import '../widgets/property_card.dart';
import 'property_details_page.dart';

/// ========================================
/// HOME PAGE (DASHBOARD)
/// Main dashboard with navbar, sidebar, and property listings
/// ========================================

class HomePage extends StatefulWidget {
  final String userEmail;

  const HomePage({
    Key? key,
    this.userEmail = 'student@urbino.it',
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isSidebarOpen = true;
  String _selectedCategory = 'All Properties';
  final List<Property> _properties = PropertyData.getSampleProperties();

  final List<String> _categories = [
    'All Properties',
    'Studios',
    'Apartments',
    'Rooms',
    'Luxury',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UrbinoColors.offWhite,
      body: Row(
        children: [
          // Sidebar
          if (_isSidebarOpen) _buildSidebar(),
          
          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Navbar
                _buildNavbar(),
                
                // Main Content Area
                Expanded(
                  child: _buildMainContent(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavbar() {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: UrbinoColors.white,
        boxShadow: const [UrbinoShadows.soft],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          children: [
            // Menu Toggle Button
            IconButton(
              icon: Icon(
                _isSidebarOpen ? Icons.menu_open : Icons.menu,
                color: UrbinoColors.darkBlue,
              ),
              onPressed: () {
                setState(() {
                  _isSidebarOpen = !_isSidebarOpen;
                });
              },
            ),
            const SizedBox(width: 16),
            
            // Logo and Title
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: UrbinoGradients.goldAccent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.home_work,
                    color: UrbinoColors.darkBlue,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Urbino Housing',
                    style: UrbinoTextStyles.bodyTextBold.copyWith(
                      fontSize: 16,
                      color: UrbinoColors.darkBlue,
                    ),
                  ),
                ],
              ),
            ),
            
            const Spacer(),
            
            // Search Bar
            Container(
              width: 300,
              height: 42,
              decoration: BoxDecoration(
                color: UrbinoColors.paleBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search properties...',
                  hintStyle: UrbinoTextStyles.smallText,
                  prefixIcon: const Icon(
                    Icons.search,
                    color: UrbinoColors.warmGray,
                    size: 20,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Notifications
            IconButton(
              icon: Stack(
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    color: UrbinoColors.darkBlue,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: UrbinoColors.brickOrange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              onPressed: () {},
            ),
            
            const SizedBox(width: 8),
            
            // User Profile
            PopupMenuButton(
              offset: const Offset(0, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              itemBuilder: (context) => <PopupMenuEntry<dynamic>>[
                const PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 18),
                      SizedBox(width: 8),
                      Text('Profile'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(Icons.settings, size: 18),
                      SizedBox(width: 8),
                      Text('Settings'),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed('/login');
                  },
                  child: const Row(
                    children: [
                      Icon(Icons.logout, size: 18, color: UrbinoColors.error),
                      SizedBox(width: 8),
                      Text(
                        'Logout',
                        style: TextStyle(
                          color: UrbinoColors.error,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: UrbinoColors.gold,
                    child: Text(
                      widget.userEmail[0].toUpperCase(),
                      style: UrbinoTextStyles.bodyTextBold.copyWith(
                        color: UrbinoColors.darkBlue,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.userEmail.split('@')[0],
                    style: UrbinoTextStyles.bodyTextBold.copyWith(
                      fontSize: 14,
                      color: UrbinoColors.darkBlue,
                    ),
                  ),
                  const Icon(
                    Icons.arrow_drop_down,
                    color: UrbinoColors.darkBlue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 260,
      decoration: BoxDecoration(
        color: UrbinoColors.white,
        boxShadow: const [UrbinoShadows.soft],
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          
          // Sidebar Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Categories',
                  style: UrbinoTextStyles.heading2.copyWith(
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 3,
                  width: 40,
                  decoration: BoxDecoration(
                    gradient: UrbinoGradients.goldAccent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Categories List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                ..._categories.map((category) => _buildSidebarItem(
                  category,
                  _getIconForCategory(category),
                  category == _selectedCategory,
                )),
                
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Divider(),
                ),
                const SizedBox(height: 8),
                
                // Additional Menu Items
                _buildSidebarItem('Favorites', Icons.favorite_outline, false),
                _buildSidebarItem('My Bookings', Icons.bookmark_outline, false),
                _buildSidebarItem('Messages', Icons.message_outlined, false),
              ],
            ),
          ),
          
          // Sidebar Footer
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: UrbinoGradients.backgroundLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: UrbinoColors.gold.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: UrbinoColors.darkBlue,
                  size: 32,
                ),
                const SizedBox(height: 8),
                Text(
                  'Need Help?',
                  style: UrbinoTextStyles.bodyTextBold.copyWith(
                    color: UrbinoColors.darkBlue,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Contact our support team',
                  style: UrbinoTextStyles.smallText,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(String title, IconData icon, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        gradient: isSelected ? UrbinoGradients.primaryButton : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? UrbinoColors.white : UrbinoColors.darkBlue,
          size: 22,
        ),
        title: Text(
          title,
          style: UrbinoTextStyles.bodyTextBold.copyWith(
            color: isSelected ? UrbinoColors.white : UrbinoColors.darkBlue,
            fontSize: 14,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: () {
          setState(() {
            _selectedCategory = title;
          });
        },
      ),
    );
  }

  IconData _getIconForCategory(String category) {
    switch (category) {
      case 'All Properties':
        return Icons.home;
      case 'Studios':
        return Icons.apartment;
      case 'Apartments':
        return Icons.business;
      case 'Rooms':
        return Icons.room_preferences;
      case 'Luxury':
        return Icons.star;
      default:
        return Icons.home;
    }
  }

  Widget _buildMainContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Urbino University Housing',
                    style: UrbinoTextStyles.heading1.copyWith(
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Exclusive accommodations for international students',
                    style: UrbinoTextStyles.subtitle,
                  ),
                ],
              ),
              // Filter Button
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: UrbinoColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: UrbinoColors.lightGold.withOpacity(0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.tune_rounded,
                      color: UrbinoColors.darkBlue,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Filters',
                      style: UrbinoTextStyles.bodyTextBold.copyWith(
                        color: UrbinoColors.darkBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Statistics Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Active Listings',
                  '${_properties.length}',
                  Icons.house_rounded,
                  UrbinoColors.darkBlue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  'Avg. Monthly',
                  '€${(_properties.map((p) => p.price).reduce((a, b) => a + b) / _properties.length).toInt()}',
                  Icons.payments_outlined,
                  UrbinoColors.brickOrange,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard(
                  'Verified',
                  '100%',
                  Icons.verified_user_outlined,
                  UrbinoColors.success,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 48),
          
          // Section Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedCategory,
                    style: UrbinoTextStyles.heading2,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    height: 2,
                    width: 32,
                    color: UrbinoColors.gold,
                  ),
                ],
              ),
              Text(
                'Showing ${_properties.length} results',
                style: UrbinoTextStyles.bodyText.copyWith(
                  color: UrbinoColors.warmGray,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Property Grid
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 2;
              if (constraints.maxWidth > 1600) {
                crossAxisCount = 5;
              } else if (constraints.maxWidth > 1200) {
                crossAxisCount = 4;
              } else if (constraints.maxWidth > 800) {
                crossAxisCount = 3;
              }
              
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.8,
                ),
                itemCount: _properties.length,
                itemBuilder: (context, index) {
                  return PropertyCard(
                    property: _properties[index],
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: UrbinoColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [UrbinoShadows.soft],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: UrbinoTextStyles.smallText,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: UrbinoTextStyles.heading2.copyWith(
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


}
