import 'package:flutter/material.dart';

import '../../../../app/widgets/app_bottom_bar.dart';

class CategoriesPage extends StatefulWidget {
  final VoidCallback? onBack;
  final ValueChanged<String>? onCategoryScan;
  final ValueChanged<String>? onCategoryManual;

  const CategoriesPage({
    super.key,
    this.onBack,
    this.onCategoryScan,
    this.onCategoryManual,
  });

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  bool get _isAr => Localizations.localeOf(context).languageCode == 'ar';

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!.call();
      return;
    }

    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _openCategorySheet(_CategoryModel item) {
    final isAr = _isAr;
    final bottomInset = AppBottomBar.barHeight(context) + 8;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return SafeArea(
          child: Container(
            margin: EdgeInsets.fromLTRB(16, 0, 16, bottomInset),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 18,
                  offset: Offset(0, 10),
                  color: Color(0x1A000000),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 46,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  isAr ? 'إضافة ${item.titleAr}' : 'Add ${item.titleEn}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                _ActionSheetOption(
                  icon: Icons.qr_code_scanner_rounded,
                  title: isAr ? 'مسح' : 'Scan',
                  subtitle: isAr ? 'استخدم الكاميرا' : 'Use camera',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    final title = isAr ? item.titleAr : item.titleEn;
                    if (widget.onCategoryScan != null) {
                      widget.onCategoryScan!(title);
                      return;
                    }
                    _snack(isAr ? 'ميزة المسح غير جاهزة حالياً' : 'Scan is not ready yet');
                  },
                ),
                const SizedBox(height: 10),
                _ActionSheetOption(
                  icon: Icons.edit_rounded,
                  title: isAr ? 'يدوي' : 'Manual',
                  subtitle: isAr ? 'إدخال يدوي' : 'Enter manually',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    final title = isAr ? item.titleAr : item.titleEn;
                    if (widget.onCategoryManual != null) {
                      widget.onCategoryManual!(title);
                      return;
                    }
                    _snack(isAr ? 'لا يوجد مسار للإدخال اليدوي' : 'No manual flow configured');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAr = _isAr;
    final title = isAr ? 'الفئات' : 'Categories';

    final items = const [
      _CategoryModel(titleEn: 'Plastic', titleAr: 'بلاستيك', imageAsset: 'assets/images/plastic.png'),
      _CategoryModel(titleEn: 'Glass', titleAr: 'زجاج', imageAsset: 'assets/images/glass.png'),
      _CategoryModel(titleEn: 'Metal', titleAr: 'معدن', imageAsset: 'assets/images/metal.png'),
      _CategoryModel(titleEn: 'Wood', titleAr: 'خشب', imageAsset: 'assets/images/wood.png'),
      _CategoryModel(titleEn: 'Paper', titleAr: 'ورق', imageAsset: 'assets/images/paper.png'),
      _CategoryModel(titleEn: 'Organics', titleAr: 'عضوي', imageAsset: 'assets/images/organics.png'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F3),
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
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                18,
                14,
                18,
                AppBottomBar.barHeight(context) + 18,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Material(
                        color: Colors.white.withValues(alpha: 0.35),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: _handleBack,
                          child: const SizedBox(
                            width: 46,
                            height: 46,
                            child: Icon(Icons.chevron_left_rounded, size: 32),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF171725),
                          ),
                        ),
                      ),
                      const SizedBox(width: 46),
                    ],
                  ),
                  const SizedBox(height: 126),
                  GridView.builder(
                    itemCount: items.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _CategoryPill(
                        title: isAr ? item.titleAr : item.titleEn,
                        imageAsset: item.imageAsset,
                        onTap: () => _openCategorySheet(item),
                      );
                    },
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

class _CategoryModel {
  final String titleEn;
  final String titleAr;
  final String imageAsset;

  const _CategoryModel({
    required this.titleEn,
    required this.titleAr,
    required this.imageAsset,
  });
}

class _CategoryPill extends StatelessWidget {
  final String title;
  final String imageAsset;
  final VoidCallback onTap;

  const _CategoryPill({
    required this.title,
    required this.imageAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: const [
              BoxShadow(
                blurRadius: 16,
                offset: Offset(0, 8),
                color: Color(0x16000000),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 92,
                height: 92,
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFFF4F6F5),
                  shape: BoxShape.circle,
                ),
                child: Image.asset(imageAsset, fit: BoxFit.contain),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF171725),
                  fontWeight: FontWeight.w900,
                  fontSize: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionSheetOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionSheetOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF7FAF9),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: const Color(0xFF2AB89A)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.black38),
            ],
          ),
        ),
      ),
    );
  }
}
