import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../app/widgets/app_bottom_bar.dart';

class DataDisplayPage extends StatefulWidget {
  /// Opens categories/sections (used from the top-left icon or Manual Add Waste).
  final VoidCallback? openCategories;

  /// Opens "My recycled waste" (required by you: from the icon in DataDisplay).
  final VoidCallback? onMyRecycleToday;

  /// Opens Shopping page (Request Pickup).
  final VoidCallback? onRequestPickup;

  /// Optional overrides for Add Waste actions.
  final VoidCallback? onAddWasteScan;
  final VoidCallback? onAddWasteManual;

  const DataDisplayPage({
    super.key,
    this.openCategories,
    this.onMyRecycleToday,
    this.onRequestPickup,
    this.onAddWasteScan,
    this.onAddWasteManual,
  });

  @override
  State<DataDisplayPage> createState() => _DataDisplayPageState();
}

class _DataDisplayPageState extends State<DataDisplayPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  bool get _isAr => Localizations.localeOf(context).languageCode == 'ar';

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  void _openAddWasteSheet() {
    final isAr = _isAr;
    final bottomInset = AppBottomBar.barHeight(context) + 8;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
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
                  isAr ? 'إضافة مخلفات' : 'Add Waste',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),

                _SheetOption(
                  icon: Icons.qr_code_scanner_rounded,
                  title: isAr ? 'مسح' : 'Scan',
                  subtitle: isAr ? 'استخدم الكاميرا' : 'Use camera',
                  onTap: () {
                    Navigator.of(ctx).pop();

                    if (widget.onAddWasteScan != null) {
                      widget.onAddWasteScan!.call();
                      return;
                    }

                    _snack(isAr
                        ? 'ميزة المسح غير جاهزة حالياً'
                        : 'Scan is not ready yet');
                  },
                ),
                const SizedBox(height: 10),
                _SheetOption(
                  icon: Icons.edit_rounded,
                  title: isAr ? 'يدوي' : 'Manual',
                  subtitle: isAr ? 'إدخال يدوي' : 'Enter manually',
                  onTap: () {
                    Navigator.of(ctx).pop();

                    // Prefer a dedicated callback, otherwise fallback to opening Categories.
                    final cb = widget.onAddWasteManual ?? widget.openCategories;
                    if (cb != null) {
                      cb();
                      return;
                    }

                    _snack(isAr
                        ? 'لا يوجد مسار للإدخال اليدوي'
                        : 'No manual flow configured');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openRequestPickup() {
    final isAr = _isAr;
    if (widget.onRequestPickup != null) {
      widget.onRequestPickup!.call();
      return;
    }
    _snack(isAr ? 'افتح صفحة التسوق' : 'Open Shopping page');
  }

  @override
  Widget build(BuildContext context) {
    // Create a dependency on locale so the page rebuilds when language changes.
    final isAr = _isAr;

    final bottomPad = AppBottomBar.barHeight(context) + 16;

    final welcome = isAr ? 'مرحباً بعودتك!' : 'Welcome back!';
    final addWaste = isAr ? 'إضافة مخلفات' : 'Add Waste';
    final addWasteSub = isAr ? 'مسح / يدوي' : 'Scan / manual';
    final requestPickup = isAr ? 'طلب استلام' : 'Request Pickup';
    final requestPickupSub = isAr ? 'جدولة' : 'Schedule';

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // header wave background
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 240,
            child: Image(
              image: AssetImage('assets/images/header_wave.png'),
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 6, 16, bottomPad),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top row: menu/categories + title + my recycle icon
                    Row(
                      children: [
                        _CircleIconButton(
                          imageAsset: 'assets/images/categories icon.png',
                          onTap: widget.openCategories,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          welcome,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Spacer(),
                        _CircleIconButton(
                          imageAsset: 'assets/images/recycle.png',
                          onTap: widget.onMyRecycleToday,
                        ),
                      ],
                    ),

                    const SizedBox(height: 130),

                    // Impact card (3 tabs metrics)
                    Align(
                      alignment: Alignment.center,
                      child: FractionallySizedBox(
                        widthFactor: 0.94,
                        child: _ImpactCard(
                          onTapRecycled: widget.onMyRecycleToday,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Quick actions
                    Row(
                      children: [
                        Expanded(
                          child: _QuickAction(
                            title: addWaste,
                            subtitle: addWasteSub,
                            iconAsset: 'assets/images/addwaste.png',
                            onTap: _openAddWasteSheet,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: _QuickAction(
                            title: requestPickup,
                            subtitle: requestPickupSub,
                            iconAsset: 'assets/images/request pick up.png',
                            onTap: _openRequestPickup,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Trees area: centered and slightly lower to match the mock.
                    Expanded(
                      child: Align(
                        alignment: const Alignment(0, -0.02),
                        child: AnimatedBuilder(
                          animation: _anim,
                          builder: (context, _) {
                            final t = _anim.value;

                            final double w = math
                                .min(MediaQuery.of(context).size.width - 32.0, 380.0)
                                .toDouble();

                            final double h = math
                                .min(MediaQuery.of(context).size.height * 0.40, 320.0)
                                .toDouble();

                            return SizedBox(
                              width: w,
                              height: h,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  // floating islands / trees
                                  _tree(
                                    asset: 'assets/images/tree_01.png',
                                    x: w * 0.02,
                                    y: h * 0.25,
                                    t: t,
                                    amp: 12,
                                    size: 112.0,
                                    phase: 0.3,
                                    frequency: 0.9,
                                  ),
                                  _tree(
                                    asset: 'assets/images/tree_02.png',
                                    x: w * 0.40,
                                    y: h * 0.14,
                                    t: t,
                                    amp: 14,
                                    size: 108.0,
                                    phase: 1.4,
                                    frequency: 1.1,
                                  ),
                                  _tree(
                                    asset: 'assets/images/tree_03.png',
                                    x: w * 0.72,
                                    y: h * 0.25,
                                    t: t,
                                    amp: 11,
                                    size: 112.0,
                                    phase: 2.3,
                                    frequency: 0.85,
                                  ),
                                  _tree(
                                    asset: 'assets/images/tree_04.png',
                                    x: w * 0.12,
                                    y: h * 0.66,
                                    t: t,
                                    amp: 9,
                                    size: 106.0,
                                    phase: 0.9,
                                    frequency: 1.25,
                                  ),
                                  _tree(
                                    asset: 'assets/images/tree_05.png',
                                    x: w * 0.64,
                                    y: h * 0.66,
                                    t: t,
                                    amp: 10,
                                    size: 100.0,
                                    phase: 1.9,
                                    frequency: 1.05,
                                  ),

                                  // falling leaves
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_02.png',
                                    x: w * 0.22,
                                    y: h * 0.08,
                                    t: t,
                                    travel: h * 0.9,
                                    speed: 1.25,
                                    phase: 0.35,
                                    size: 17,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_03.png',
                                    x: w * 0.32,
                                    y: h * 0.02,
                                    t: t,
                                    travel: h * 0.92,
                                    speed: 1.1,
                                    phase: 0.6,
                                    size: 18,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_01.png',
                                    x: w * 0.42,
                                    y: h * 0.06,
                                    t: t,
                                    travel: h * 0.88,
                                    speed: 1.35,
                                    phase: 0.82,
                                    size: 17,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_02.png',
                                    x: w * 0.52,
                                    y: h * 0.04,
                                    t: t,
                                    travel: h * 0.86,
                                    speed: 1.2,
                                    phase: 0.52,
                                    size: 16,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_03.png',
                                    x: w * 0.62,
                                    y: h * 0.1,
                                    t: t,
                                    travel: h * 0.8,
                                    speed: 1.05,
                                    phase: 0.7,
                                    size: 16,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_01.png',
                                    x: w * 0.72,
                                    y: h * 0.12,
                                    t: t,
                                    travel: h * 0.83,
                                    speed: 1.3,
                                    phase: 0.95,
                                    size: 17,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_02.png',
                                    x: w * 0.82,
                                    y: h * 0.14,
                                    t: t,
                                    travel: h * 0.87,
                                    speed: 1.18,
                                    phase: 0.25,
                                    size: 16,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_03.png',
                                    x: w * 0.18,
                                    y: h * 0.16,
                                    t: t,
                                    travel: h * 0.9,
                                    speed: 1.4,
                                    phase: 0.5,
                                    size: 15,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_01.png',
                                    x: w * 0.28,
                                    y: h * 0.14,
                                    t: t,
                                    travel: h * 0.84,
                                    speed: 1.22,
                                    phase: 0.15,
                                    size: 16,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_02.png',
                                    x: w * 0.38,
                                    y: h * 0.18,
                                    t: t,
                                    travel: h * 0.82,
                                    speed: 1.08,
                                    phase: 0.78,
                                    size: 15,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_03.png',
                                    x: w * 0.48,
                                    y: h * 0.16,
                                    t: t,
                                    travel: h * 0.88,
                                    speed: 1.28,
                                    phase: 0.64,
                                    size: 16,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_01.png',
                                    x: w * 0.58,
                                    y: h * 0.2,
                                    t: t,
                                    travel: h * 0.85,
                                    speed: 1.12,
                                    phase: 0.4,
                                    size: 15,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_02.png',
                                    x: w * 0.68,
                                    y: h * 0.18,
                                    t: t,
                                    travel: h * 0.9,
                                    speed: 1.32,
                                    phase: 0.9,
                                    size: 16,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_03.png',
                                    x: w * 0.78,
                                    y: h * 0.2,
                                    t: t,
                                    travel: h * 0.86,
                                    speed: 1.16,
                                    phase: 0.58,
                                    size: 15,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_01.png',
                                    x: w * 0.1,
                                    y: h * 0.22,
                                    t: t,
                                    travel: h * 0.82,
                                    speed: 1.26,
                                    phase: 0.27,
                                    size: 15,
                                  ),
                                  _fallingLeaf(
                                    asset: 'assets/images/leaf_02.png',
                                    x: w * 0.9,
                                    y: h * 0.16,
                                    t: t,
                                    travel: h * 0.88,
                                    speed: 1.1,
                                    phase: 0.73,
                                    size: 16,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tree({
    required String asset,
    required double x,
    required double y,
    required double t,
    required double amp,
    required double size,
    double phase = 0,
    double frequency = 1,
  }) {
    final dy = math.sin((t * math.pi * 2 * frequency) + phase) * amp;
    return Positioned(
      left: x,
      top: y + dy,
      child: Image.asset(asset, width: size),
    );
  }

  Widget _fallingLeaf({
    required String asset,
    required double x,
    required double y,
    required double t,
    required double travel,
    required double speed,
    double phase = 0,
    double size = 16,
    double sway = 6,
    double opacity = 0.85,
  }) {
    final progress = (t * speed + phase) % 1;
    final dy = progress * travel;
    final dx = math.sin((t * math.pi * 2) + phase) * sway;
    return Positioned(
      left: x + dx,
      top: y + dy,
      child: Opacity(
        opacity: opacity,
        child: Image.asset(asset, width: size),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final String imageAsset;
  final VoidCallback? onTap;

  const _CircleIconButton({
    required this.imageAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.25),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 54,
          height: 54,
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Image.asset(imageAsset, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}

class _ImpactCard extends StatelessWidget {
  final VoidCallback? onTapRecycled;

  const _ImpactCard({this.onTapRecycled});

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    final recycledTitle = isAr ? 'تمت إعادة التدوير اليوم' : 'Recycled today';
    final incomeTitle = isAr ? 'الدخل' : 'Income';
    final co2Title = isAr ? 'تم توفير CO₂' : 'CO₂ saved';

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF7BCF9A), Color(0xFF2AB89A)],
        ),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 10),
            color: Color(0x1A000000),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _ImpactItem(
              icon: Icons.recycling_rounded,
              title: recycledTitle,
              value: '4.0 kg',
              onTap: onTapRecycled,
            ),
          ),
          _divider(),
          Expanded(
            child: _ImpactItem(
              icon: Icons.attach_money_rounded,
              title: incomeTitle,
              value: '+12.50\$',
              valueColor: const Color(0xFFDCE56A),
            ),
          ),
          _divider(),
          Expanded(
            child: _ImpactItem(
              icon: Icons.cloud_outlined,
              title: co2Title,
              value: '20kg',
              valueColor: const Color(0xFFDCE56A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 34,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: Colors.white.withValues(alpha: 0.35),
    );
  }
}

class _ImpactItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color? valueColor;
  final VoidCallback? onTap;

  const _ImpactItem({
    required this.icon,
    required this.title,
    required this.value,
    this.valueColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Row(
      children: [
        Icon(icon, size: 18, color: Colors.white.withValues(alpha: 0.9)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: valueColor ?? Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    if (onTap == null) return content;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: content,
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconAsset;
  final VoidCallback onTap;

  const _QuickAction({
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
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
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF7F5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
                  child: Image.asset(
                    iconAsset,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 2),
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
            ],
          ),
        ),
      ),
    );
  }
}

class _SheetOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SheetOption({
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


