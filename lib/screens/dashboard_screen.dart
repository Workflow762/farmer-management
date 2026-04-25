import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width >= 1024;
    final isTablet = size.width >= 600 && size.width < 1024;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Farmer Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surface,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.primary,
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: (!isDesktop && !isTablet) ? _buildDrawer(context) : null,
      body: Row(
        children: [
          if (isDesktop || isTablet) _buildNavigationSideBar(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 32),
                  _buildStatsGrid(isDesktop, size.width),
                  const SizedBox(height: 32),
                  _buildRecentActivitySection(context),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: (!isDesktop && !isTablet) ? _buildBottomNav() : null,
    );
  }

  Widget _buildNavigationSideBar(BuildContext context) {
    return Container(
      width: 250,
      color: AppColors.surface,
      child: Column(
        children: [
          const SizedBox(height: 20),
          _buildNavItem(Icons.dashboard_rounded, 'Overview', 0),
          _buildNavItem(Icons.eco_rounded, 'Crops', 1),
          _buildNavItem(Icons.analytics_rounded, 'Analytics', 2),
          _buildNavItem(Icons.person_rounded, 'Profile', 3, onTap: () => Navigator.pushNamed(context, '/profile')),
          _buildNavItem(Icons.settings_rounded, 'Settings', 4, onTap: () => Navigator.pushNamed(context, '/settings')),
          const Spacer(),
          _buildNavItem(Icons.logout_rounded, 'Logout', 5, color: Colors.red, onTap: () => Navigator.pushReplacementNamed(context, '/login')),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, {Color? color, VoidCallback? onTap}) {
    bool isSelected = _selectedIndex == index;
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primary : (color ?? Colors.grey)),
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? AppColors.primary : (color ?? Colors.black87),
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      onTap: onTap ?? () => setState(() => _selectedIndex = index),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Back, Shubham!',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Manage your farm and monitor growth today.',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(bool isDesktop, double width) {
    int crossAxisCount = isDesktop ? 4 : (width >= 600 ? 2 : 1);
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      childAspectRatio: isDesktop ? 1.4 : 1.6,
      children: [
        _buildStatCard('Active Crops', '12', Icons.eco_outlined, AppColors.primary),
        _buildStatCard('Monthly Income', '₹45.2k', Icons.payments_outlined, Colors.blue),
        _buildStatCard('Field Health', '94%', Icons.health_and_safety_outlined, Colors.orange),
        _buildStatCard('Pending Tasks', '05', Icons.task_alt_outlined, Colors.purple),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Colors.grey.shade100),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                Text(
                  title,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivitySection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Activities',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            TextButton(onPressed: () {}, child: const Text('View All')),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: Colors.grey.shade100),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey.shade50),
            itemBuilder: (context, index) => ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: AppColors.primary, size: 18),
              ),
              title: Text('Activity ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Task completed successfully in Sector B'),
              trailing: Text('${index + 1}h ago', style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(gradient: AppColors.greenGradient),
            accountName: Text('Shubham Farmer'),
            accountEmail: Text('shubham@farmer.com'),
            currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: AppColors.primary)),
          ),
          _buildNavItem(Icons.dashboard_rounded, 'Dashboard', 0),
          _buildNavItem(Icons.eco_rounded, 'My Crops', 1),
          _buildNavItem(Icons.person_rounded, 'Profile', 3, onTap: () => Navigator.pushNamed(context, '/profile')),
          _buildNavItem(Icons.settings_rounded, 'Settings', 4, onTap: () => Navigator.pushNamed(context, '/settings')),
          const Spacer(),
          _buildNavItem(Icons.logout_rounded, 'Logout', 5, color: Colors.red, onTap: () => Navigator.pushReplacementNamed(context, '/login')),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex > 2 ? 0 : _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), activeIcon: Icon(Icons.dashboard_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.eco_outlined), activeIcon: Icon(Icons.eco_rounded), label: 'Crops'),
        BottomNavigationBarItem(icon: Icon(Icons.analytics_outlined), activeIcon: Icon(Icons.analytics_rounded), label: 'Stats'),
      ],
    );
  }
}
