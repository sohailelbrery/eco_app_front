import 'package:flutter/material.dart';
import 'package:eco_app_front/app/widgets/app_bottom_bar.dart';

class PointsCollectionPage extends StatelessWidget {
  final VoidCallback goBackToData;

  const PointsCollectionPage({
    super.key,
    required this.goBackToData,
  });

  @override
  Widget build(BuildContext context) {
    final topSafe = MediaQuery.of(context).padding.top;

    // Rebuild on locale change + simple Arabic labels
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    final pointsLabel = isAr ? 'نقاط' : 'points';
    final totalLabel = isAr ? 'الإجمالي' : 'Total';
    final rankLabel = isAr ? 'الترتيب' : 'Rank';
    final profitLabel = isAr ? 'الربح' : 'Profit';
    final completedLabel = isAr ? 'مكتمل' : 'completed';

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/points_bg.png',
              fit: BoxFit.cover,
            ),
          ),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 220,
            child: Image(
              image: AssetImage('assets/images/points_bg_top.png'),
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                topSafe + 14,
                16,
                AppBottomBar.barHeight(context) + 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _circleButton(
                        icon: Icons.arrow_back_ios_new_rounded,
                        onTap: goBackToData,
                      ),
                      const SizedBox(width: 10),
                      const CircleAvatar(
                        radius: 14,
                        backgroundColor: Color(0xFFD9D0F6),
                      ),
                      const SizedBox(width: 10),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mayar Mostafa',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Cairo',
                            style: TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                        ],
                      ),
                      const Spacer(),
                      _circleButton(
                        icon: Icons.notifications_none_rounded,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        pointsLabel,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 10),
                      _progressBadge('43%', completedLabel),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Image.asset('assets/images/points_05.png', width: 20),
                      const SizedBox(width: 6),
                      Image.asset('assets/images/points_06.png', width: 20),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _MetricCard(
                            iconAsset: 'assets/images/points_07.png',
                            title: totalLabel,
                            valueText: '4 / 5',
                            lineColor: Color(0xFFEA4C4C),
                          ),
                          SizedBox(height: 14),
                          _MetricCard(
                            iconAsset: 'assets/images/points_08.png',
                            title: rankLabel,
                            valueText: '4 / 5',
                            lineColor: Color(0xFFF6A528),
                          ),
                          SizedBox(height: 14),
                          _MetricCard(
                            iconAsset: 'assets/images/points_09.png',
                            title: profitLabel,
                            valueText: '4 / 5',
                            lineColor: Color(0xFF2D66F6),
                          ),
                        ],
                      ),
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

  Widget _progressBadge(String text, String completedText) {
    return Container(
      width: 54,
      height: 54,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black87, width: 1.2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900)),
          Text(completedText, style: const TextStyle(fontSize: 9)),
        ],
      ),
    );
  }

  Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.30),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black87),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String iconAsset;
  final String title;
  final String valueText;
  final Color lineColor;

  const _MetricCard({
    required this.iconAsset,
    required this.title,
    required this.valueText,
    required this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFF0F0F0),
            child: Image.asset(iconAsset, width: 18),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(valueText, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Container(
            height: 3.5,
            decoration: BoxDecoration(
              color: lineColor,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}
