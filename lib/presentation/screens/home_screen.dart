import 'dart:ui';
import 'package:api_basics_app/presentation/screens/image_upload_page.dart';
import 'package:api_basics_app/presentation/screens/posts_screen.dart';
import 'package:api_basics_app/presentation/screens/users_page.dart';
import 'package:flutter/material.dart';

import 'crud_manager_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFF),
      body: Stack(
        children: [
          // 1. Enhanced Studio Background with Mesh Gradients
          const _StudioBackground(),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 50, width: double.infinity),
                  const _HeaderSection(),
                  const SizedBox(height: 44),

                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      childAspectRatio: 0.88,
                      children: [
                        _buildEliteTile(context, "api_basics_app", Icons.auto_awesome_mosaic_rounded, "TASK 6.1", const PostsScreen()),
                        _buildEliteTile(context, "crud_api_app", Icons.edit_calendar_rounded, "TASK 6.2", const CrudManagerScreen()),
                        _buildEliteTile(context, "users_app", Icons.hub_rounded, "TASK 6.3", UsersPage()),
                        _buildEliteTile(context, "image_upload_app", Icons.cloud_done_rounded, "TASK 6.4",  ImageUploadPage()),
                      ],
                    ),
                  ),

                  // Footer branding for extra "Pro" feel
                  const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text(
                      "Powered by Clean Architecture",
                      style: TextStyle(color: Colors.blueGrey, fontSize: 11, fontWeight: FontWeight.w500, letterSpacing: 0.5),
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

  Widget _buildEliteTile(BuildContext context, String title, IconData icon, String subtitle, Widget target) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade900.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.75),
              borderRadius: BorderRadius.circular(35),
              border: Border.all(color: Colors.white.withOpacity(0.9), width: 1.5),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => target)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // High-contrast icon container
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.blue.shade400, Colors.blue.shade700],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Icon(icon, color: Colors.white, size: 26),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        title,
                        style: TextStyle(color: Colors.blueGrey.shade900, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: -0.5),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(color: Colors.blue.shade600, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Premium Pill Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_user_rounded, size: 14, color: Colors.blue),
              const SizedBox(width: 6),
              Text(
                "NEURO APP FLUTTER INTERNSHIP REMOTE",
                style: TextStyle(color: Colors.blueGrey.shade800, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 0.8),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Gradient Text Effect Title
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.blueGrey.shade900, Colors.blue.shade900],
          ).createShader(bounds),
          child: const Text(
            "Basic Api App",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900, letterSpacing: -1.5),
          ),
        ),
        const SizedBox(height: 8),
        // Decorative Divider
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 8, height: 4, decoration: BoxDecoration(color: Colors.blue.shade300, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 4),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.blue.shade600, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 4),
            Container(width: 8, height: 4, decoration: BoxDecoration(color: Colors.blue.shade300, borderRadius: BorderRadius.circular(2))),
          ],
        )
      ],
    );
  }
}

class _StudioBackground extends StatelessWidget {
  const _StudioBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -150,
          right: -100,
          child: _GlowShape(color: Colors.blue.shade100.withOpacity(0.5), size: 500),
        ),
        Positioned(
          bottom: -100,
          left: -100,
          child: _GlowShape(color: Colors.indigo.shade50.withOpacity(0.6), size: 600),
        ),
      ],
    );
  }
}

class _GlowShape extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowShape({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withOpacity(0)]),
      ),
    );
  }
}