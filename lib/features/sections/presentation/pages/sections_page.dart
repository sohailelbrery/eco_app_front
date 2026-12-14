import 'package:flutter/material.dart';

import 'package:eco_app_front/gen_l10n/app_localizations.dart';

import '../../../../app/widgets/app_bottom_bar.dart';
import '../../../../app/widgets/eco_header.dart';

class SectionsPage extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback openPaymentMethods;
  final VoidCallback openCategories;
  final VoidCallback openServices;
  final VoidCallback openSettings;


  final VoidCallback openPriceList;

  const SectionsPage({
    super.key,
    required this.onBack,
    required this.openPaymentMethods,
    required this.openCategories,
    required this.openServices,
    required this.openSettings,
    required this.openPriceList,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final topSafe = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 220,
            child: Image(
              image: AssetImage('assets/images/header_wave.png'),
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                18,
                topSafe + 14,
                18,
                AppBottomBar.barHeight(context) + 18,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EcoHeader(
                    title: t.sections.toUpperCase(),
                    onBack: onBack,
                  ),
                  const SizedBox(height: 60),

                  GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.35,
                    children: [
                      _SectionCard(
                        icon: Icons.credit_card_rounded,
                        title: t.paymentMethods,
                        onTap: openPaymentMethods,
                      ),
                      _SectionCard(
                        icon: Icons.category_rounded,
                        title: t.categories,
                        onTap: openCategories,
                      ),
                      _SectionCard(
                        icon: Icons.support_agent_rounded,
                        title: t.services,
                        onTap: openServices,
                      ),
                      _SectionCard(
                        icon: Icons.settings_rounded,
                        title: t.settings,
                        onTap: openSettings,
                      ),


                      _SectionCard(
                        icon: Icons.list_alt_rounded,
                        title: 'Price list',
                        onTap: openPriceList,
                      ),

                      const SizedBox.shrink(),
                    ],
                  ),

                  const SizedBox(height: 18),
                  Text(
                    t.news,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 12),
                  _NewsTile(
                    title: t.plasticTips,
                    subtitle: t.plasticTipsSub,
                  ),
                  const SizedBox(height: 12),
                  _NewsTile(
                    title: t.pickupUpdates,
                    subtitle: t.pickupUpdatesSub,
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

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              blurRadius: 18,
              offset: Offset(0, 10),
              color: Color(0x14000000),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFEFF7F5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF2AB89A)),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _NewsTile({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              blurRadius: 18,
              offset: Offset(0, 10),
              color: Color(0x12000000),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFEFF7F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.article_outlined, color: Color(0xFF2AB89A)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
