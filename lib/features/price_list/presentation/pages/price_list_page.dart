import 'package:flutter/material.dart';
import '../../../../app/widgets/app_bottom_bar.dart';
import '../../../../app/widgets/eco_header.dart';

class PriceListPage extends StatefulWidget {
  const PriceListPage({super.key});

  @override
  State<PriceListPage> createState() => _PriceListPageState();
}

class _PriceListPageState extends State<PriceListPage> {
  int _tab = 0; // 0=Weight, 1=Material, 2=Price

  final List<(String, String, String)> _rows = const [
    ('1 kg', 'Plastic', '+1.50\$'),
    ('1 kg', 'Glass', '+2.25\$'),
    ('1 kg', 'Organic', '+1.75\$'),
    ('1 kg', 'Metal', '+0.50\$'),
    ('1 kg', 'Paper', '+1.50\$'),

  ];

  double _parseKg(String weightText) {
    // "1 kg" -> 1
    final m = RegExp(r'(\d+(\.\d+)?)').firstMatch(weightText);
    if (m == null) return 0;
    return double.tryParse(m.group(1)!) ?? 0;
  }

  double _parsePrice(String priceText) {
    // "+1.50$" -> 1.50
    final m = RegExp(r'(\d+(\.\d+)?)').firstMatch(priceText);
    if (m == null) return 0;
    return double.tryParse(m.group(1)!) ?? 0;
  }

  List<(String, String, String)> _visibleRows() {
    final list = _rows.toList();

    if (_tab == 0) {
      // Weight
      list.sort((a, b) => _parseKg(a.$1).compareTo(_parseKg(b.$1)));
    } else if (_tab == 1) {
      // Material (A -> Z)
      list.sort((a, b) {
        final am = a.$2.toLowerCase();
        final bm = b.$2.toLowerCase();
        final c = am.compareTo(bm);
        if (c != 0) return c;
        return _parseKg(a.$1).compareTo(_parseKg(b.$1)); // tie-breaker
      });
    } else {
      // Price (low -> high)
      list.sort((a, b) {
        final ap = _parsePrice(a.$3);
        final bp = _parsePrice(b.$3);
        final c = ap.compareTo(bp);
        if (c != 0) return c;
        return _parseKg(a.$1).compareTo(_parseKg(b.$1)); // tie-breaker
      });
    }

    return list;
  }

  void _setTab(int i) {
    if (i == _tab) return;
    setState(() => _tab = i);
  }

  @override
  Widget build(BuildContext context) {
    final topSafe = MediaQuery.of(context).padding.top;
    final rows = _visibleRows();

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
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                18,
                topSafe + 18,
                18,
                AppBottomBar.barHeight(context) + 18,
              ),
              child: Column(
                children: [
                  EcoHeader(
                    title: 'PRICE LIST',
                    onBack: () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(height: 130),

                  _TopTabs(
                    active: _tab,
                    onTap: _setTab,
                  ),

                  const SizedBox(height: 14),

                  Expanded(
                    child: ListView.separated(
                      itemCount: rows.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final (w, m, p) = rows[i];
                        return Container(
                          height: 52,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFF2AB89A),
                              width: 1.2,
                            ),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 70,
                                child: Text(
                                  w,
                                  style: const TextStyle(fontWeight: FontWeight.w900),
                                ),
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    m,
                                    style: const TextStyle(fontWeight: FontWeight.w900),
                                  ),
                                ),
                              ),
                              Text(
                                p,
                                style: const TextStyle(
                                  color: Color(0xFF2AB89A),
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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
}

class _TopTabs extends StatelessWidget {
  final int active; // 0..2
  final ValueChanged<int> onTap;

  const _TopTabs({
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const h = 46.0;

    return Container(
      height: h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF7BCF9A), Color(0xFF2AB89A)],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final seg = c.maxWidth / 3;

          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                left: (active * seg) + 3,
                top: 3,
                width: seg - 6,
                height: h - 6,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                ),
              ),

              Row(
                children: [
                  _TabBtn(
                    label: 'Weight',
                    onTap: () => onTap(0),
                  ),
                  _TabBtn(
                    label: 'Material',
                    onTap: () => onTap(1),
                  ),
                  _TabBtn(
                    label: 'Price',
                    onTap: () => onTap(2),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TabBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _TabBtn({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
