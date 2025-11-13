import 'package:best_flutter_ui_templates/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  final String _name = 'Kinshuk Saxena';
  final String _role = 'Flutter Developer • MERN Enthusiast • UI/UX Designer';
  final String _email = 'kinshuksaxena3@gmail.com';
  final String _bio =
      'I am a passionate Flutter & MERN developer who loves creating smooth, '
      'modern, and efficient user experiences. I’ve built full-stack apps, worked '
      'with animations, APIs, and developed polished UI using best design practices. '
      'I enjoy solving challenges, building scalable systems, and delivering clean, '
      'professional mobile & web applications.';

  final String _linkedin = 'https://www.linkedin.com/in/kinshuk-saxena-/';
  final String _github = 'https://github.com/kinshukkush';

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLightMode =
        MediaQuery.of(context).platformBrightness == Brightness.light;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        centerTitle: true,
        backgroundColor: AppTheme.nearlyWhite,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isLightMode ? Colors.black : Colors.white,
        ),
        titleTextStyle: TextStyle(
          color: isLightMode ? Colors.black : Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: AppTheme.nearlyWhite,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 8),

            /// Profile Image with Zoom Animation
            AnimatedScale(
              scale: 1,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutBack,
              child: Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.grey.withOpacity(0.4),
                      offset: const Offset(2, 4),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset(
                    'assets/images/userImage.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Name with Fade Animation
            AnimatedOpacity(
              opacity: 1,
              duration: const Duration(milliseconds: 900),
              child: Text(
                _name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isLightMode ? AppTheme.darkText : Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 6),

            Text(
              _role,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isLightMode
                    ? AppTheme.grey
                    : AppTheme.white.withOpacity(0.9),
              ),
            ),

            const SizedBox(height: 20),

            /// Contact card
            _buildCard(
              title: 'Contact',
              child: Column(children: [_infoRow(Icons.email, _email)]),
            ),

            const SizedBox(height: 12),

            /// Social Media
            _buildCard(
              title: 'Social Profiles',
              child: Column(
                children: [
                  _socialRow(Icons.linked_camera, 'LinkedIn', _linkedin),
                  const SizedBox(height: 10),
                  _socialRow(Icons.code, 'GitHub', _github),
                ],
              ),
            ),

            const SizedBox(height: 12),

            /// Bio Section
            _buildCard(
              title: 'About Me',
              child: Text(
                _bio,
                style: TextStyle(fontSize: 14, color: AppTheme.dark_grey),
              ),
            ),

            const SizedBox(height: 24),

            /// Button with animation
            AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              child: ElevatedButton.icon(
                onPressed: () => _launchUrl(_linkedin),
                icon: const Icon(Icons.person),
                label: const Text('Visit My Profile'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            Text('App version: 1.0.0', style: TextStyle(color: AppTheme.grey)),
          ],
        ),
      ),
    );
  }

  /// Reusable Card Widget
  Widget _buildCard({required String title, required Widget child}) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }

  /// Contact Row
  Widget _infoRow(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 12),
        SelectableText(value),
      ],
    );
  }

  /// Social Row
  Widget _socialRow(IconData icon, String label, String url) {
    return InkWell(
      onTap: () => _launchUrl(url),
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 14),
        ],
      ),
    );
  }
}
