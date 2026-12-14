import 'package:flutter/material.dart';
import 'package:eco_app_front/app/widgets/app_bottom_bar.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // لو الصفحة بتتفتح كـ route فوق الـ MainShell ومش ظاهر BottomBar
    // تقدر تستبدل السطر ده بـ MediaQuery.of(context).padding.bottom + 20
    final bottomPad = AppBottomBar.barHeight(context) + 20;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Header wave
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 220,
            child: Image.asset(
              'assets/images/header_wave.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, 12, 20, bottomPad),
              child: Column(
                children: [
                  // Back + centered title
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios_new_rounded),
                      ),
                      const Spacer(),
                      const Text(
                        'Categories',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 14),

                  _CategoryPill(
                    title: 'Plastic',
                    icon: Icons.view_agenda_rounded,
                    onTap: () {},
                  ),
                  _CategoryPill(
                    title: 'Glass',
                    icon: Icons.wine_bar_rounded,
                    onTap: () {},
                  ),
                  _CategoryPill(
                    title: 'Metal',
                    icon: Icons.construction_rounded,
                    onTap: () {},
                  ),
                  _CategoryPill(
                    title: 'wood',
                    icon: Icons.forest_rounded,
                    onTap: () {},
                  ),
                  _CategoryPill(
                    title: 'Paper',
                    icon: Icons.menu_book_rounded,
                    onTap: () {},
                  ),
                  _CategoryPill(
                    title: 'Organics',
                    icon: Icons.apple_rounded,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  const _CategoryPill({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: Container(
          height: 62,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Color(0xFF7BCF9A), Color(0xFF2AB89A)],
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 18,
                offset: Offset(0, 10),
                color: Color(0x18000000),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(21),
                ),
                child: Icon(icon, color: const Color(0xFF2AB89A), size: 22),
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
