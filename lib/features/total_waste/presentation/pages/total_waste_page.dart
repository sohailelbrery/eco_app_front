import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/widgets/app_bottom_bar.dart';
import '../../data/datasources/mock_total_waste_datasource.dart';
import '../../data/repositories/total_waste_repository_impl.dart';
import '../../domain/entities/waste_category.dart';
import '../controller/total_waste_controller.dart';

class TotalWastePage extends StatelessWidget {
  static const String routeCollected = '/';
  static const String routeMyRecycled = '/my-recycled';

  final String initialRoute;

  const TotalWastePage({super.key, this.initialRoute = routeCollected});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TotalWasteController(
        TotalWasteRepositoryImpl(MockTotalWasteDataSource()),
      )..load(),
      child: _TotalWasteNavigator(initialRoute: initialRoute),
    );
  }
}

class _TotalWasteNavigator extends StatelessWidget {
  final String initialRoute;
  const _TotalWasteNavigator({required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: initialRoute,
      onGenerateRoute: (settings) {
        final name = settings.name ?? TotalWastePage.routeCollected;

        switch (name) {
          case TotalWastePage.routeMyRecycled:
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const _MyRecycledWasteView(),
            );
          case TotalWastePage.routeCollected:
          default:
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => const _TotalCollectedView(),
            );
        }
      },
    );
  }
}

class _TotalCollectedView extends StatelessWidget {
  const _TotalCollectedView();

  @override
  Widget build(BuildContext context) {
    final bottomPad = AppBottomBar.barHeight(context) + 20;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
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
            child: Padding(
              padding: EdgeInsets.fromLTRB(18, 12, 18, bottomPad),
              child: Consumer<TotalWasteController>(
                builder: (context, c, _) {
                  if (c.loading) {
                    return const _PageLoadingState(
                      title: 'Total Waste collected',
                      presentActive: false,
                    );
                  }
                  if (c.error != null) {
                    return Center(child: Text('Error: ${c.error}'));
                  }

                  return Column(
                    children: [
                      Row(
                        children: const [
                          SizedBox(width: 48),
                          Spacer(),
                          Text(
                            'Total Waste collected',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Spacer(),
                          SizedBox(width: 48),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _TotalCollectedBody(
                        categories: c.categories,
                        totalKg: c.summary?.totalKg ?? 0,
                        income: c.summary?.income ?? 0,
                        co2: c.summary?.co2 ?? 0,
                        highlightTitle: c.summary?.highlightTitle ?? '',
                      ),
                      const SizedBox(height: 14),
                      const _BottomCupBar(presentActive: false),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MyRecycledWasteView extends StatelessWidget {
  const _MyRecycledWasteView();

  @override
  Widget build(BuildContext context) {
    final bottomPad = AppBottomBar.barHeight(context) + 20;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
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
            child: Padding(
              padding: EdgeInsets.fromLTRB(18, 12, 18, bottomPad),
              child: Consumer<TotalWasteController>(
                builder: (context, c, _) {
                  if (c.loading) {
                    return const _PageLoadingState(
                      title: 'My recycled waste',
                      presentActive: true,
                    );
                  }
                  if (c.error != null) {
                    return Center(child: Text('Error: ${c.error}'));
                  }

                  return Column(
                    children: [
                      Row(
                        children: const [
                          SizedBox(width: 48),
                          Spacer(),
                          Text(
                            'My recycled waste',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Spacer(),
                          SizedBox(width: 48),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: _MyRecycledBody(history: c.history),
                      ),
                      const SizedBox(height: 14),
                      const _BottomCupBar(presentActive: true),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalCollectedBody extends StatelessWidget {
  const _TotalCollectedBody({
    required this.categories,
    required this.totalKg,
    required this.income,
    required this.co2,
    required this.highlightTitle,
  });

  final List<WasteCategory> categories;
  final double totalKg;
  final double income;
  final double co2;
  final String highlightTitle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 130,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0xFF7BCF9A), Color(0xFF2AB89A)],
              ),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 20,
                  color: Color(0x1A000000),
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${totalKg.toStringAsFixed(0)} kg',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        highlightTitle.isEmpty ? 'Plastic saved' : highlightTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(
                            Icons.local_drink_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              height: 6,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  width: 46,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCE56A),
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '+ ${income.toStringAsFixed(2)}\$',
                      style: const TextStyle(
                        color: Color(0xFFDCE56A),
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Income',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${co2.toStringAsFixed(0)}CO2',
                      style: const TextStyle(
                        color: Color(0xFFDCE56A),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final it = categories[i];
                return _CategoryLineItem(
                  title: it.name,
                  kg: it.kg,
                  active: i == 0,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryLineItem extends StatelessWidget {
  const _CategoryLineItem({
    required this.title,
    required this.kg,
    required this.active,
  });

  final String title;
  final double kg;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: active ? const Color(0xFF2AB89A) : Colors.black26,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Container(width: 2, height: 34, color: Colors.black12),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: active ? const Color(0xFF2AB89A) : Colors.black87,
                ),
              ),
              const Spacer(),
              Text(
                '${kg.toStringAsFixed(0)}kg',
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MyRecycledBody extends StatelessWidget {
  const _MyRecycledBody({required this.history});

  final List<WasteCategory> history;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF7BCF9A), Color(0xFF2AB89A)],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          itemCount: history.length,
          separatorBuilder: (_, _) => const Divider(height: 12, color: Color(0x11000000)),
          itemBuilder: (context, i) {
            final it = history[i];
            return Row(
              children: [
                SizedBox(
                  width: 90,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${it.kg.toStringAsFixed(0)} kg',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        it.name,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '+ ${it.income.toStringAsFixed(2)}\$',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF2AB89A),
                      ),
                    ),
                    const Text(
                      'Income',
                      style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.delete_rounded, color: Color(0xFFDCE56A)),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PageLoadingState extends StatelessWidget {
  final String title;
  final bool presentActive;

  const _PageLoadingState({
    required this.title,
    required this.presentActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const SizedBox(width: 48),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const Spacer(),
            const SizedBox(width: 48),
          ],
        ),
        const SizedBox(height: 16),
        const Expanded(child: _LoadingContent()),
        const SizedBox(height: 14),
        _BottomCupBar(
          presentActive: presentActive,
          loadingMode: true,
        ),
      ],
    );
  }
}

class _LoadingContent extends StatelessWidget {
  const _LoadingContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 130,
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Color(0xFF7BCF9A), Color(0xFF2AB89A)],
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 20,
                color: Color(0x1A000000),
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _LoadingPill(width: 78, height: 20),
                        SizedBox(height: 10),
                        _LoadingPill(width: 106, height: 12),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      _LoadingPill(width: 70, height: 18, color: Color(0xFFDCE56A)),
                      SizedBox(height: 10),
                      _LoadingPill(width: 52, height: 12),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Row(
                children: const [
                  Icon(Icons.local_drink_rounded, color: Colors.white, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: _LoadingPill(
                      width: double.infinity,
                      height: 6,
                      color: Color(0x66FFFFFF),
                    ),
                  ),
                  SizedBox(width: 10),
                  _LoadingPill(
                    width: 16,
                    height: 16,
                    color: Color(0xFFDCE56A),
                    bordered: true,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Expanded(
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) => _LoadingCategoryLine(active: index == 0),
          ),
        ),
      ],
    );
  }
}

class _LoadingCategoryLine extends StatelessWidget {
  final bool active;

  const _LoadingCategoryLine({required this.active});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: active ? const Color(0xFF2AB89A) : Colors.black26,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            Container(width: 2, height: 34, color: Colors.black12),
          ],
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Row(
            children: [
              _LoadingPill(width: 90, height: 14, color: Color(0xFFF1F3F4)),
              Spacer(),
              _LoadingPill(width: 36, height: 14, color: Color(0xFFF1F3F4)),
            ],
          ),
        ),
      ],
    );
  }
}

class _LoadingPill extends StatelessWidget {
  final double width;
  final double height;
  final Color color;
  final bool bordered;

  const _LoadingPill({
    required this.width,
    required this.height,
    this.color = const Color(0xCCFFFFFF),
    this.bordered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
        border: bordered ? Border.all(color: Colors.white, width: 2) : null,
      ),
    );
  }
}

class _BottomCupBar extends StatefulWidget {
  final bool presentActive;
  final bool loadingMode;

  const _BottomCupBar({
    required this.presentActive,
    this.loadingMode = false,
  });

  @override
  State<_BottomCupBar> createState() => _BottomCupBarState();
}

class _BottomCupBarState extends State<_BottomCupBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: !widget.loadingMode);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leftColor = widget.presentActive ? Colors.black38 : Colors.black;
    final rightColor = widget.presentActive ? Colors.black : Colors.black38;

    return Row(
      children: [
        Expanded(
          child: Text(
            'point',
            textAlign: TextAlign.left,
            style: TextStyle(fontWeight: FontWeight.w900, color: leftColor),
          ),
        ),
        Expanded(
          flex: 2,
          child: LayoutBuilder(
            builder: (context, c) {
              final barW = c.maxWidth;
              final barH = widget.loadingMode ? 14.0 : 12.0;
              final cupSize = widget.loadingMode ? 32.0 : 28.0;

              return SizedBox(
                height: widget.loadingMode ? 38 : 34,
                child: AnimatedBuilder(
                  animation: _c,
                  builder: (context, _) {
                    final t = _c.value;
                    final dx = widget.loadingMode
                        ? (barW - cupSize) * t
                        : ((barW - cupSize) / 2) + math.sin(t * math.pi * 2) * 28;
                    final rot = math.sin(t * math.pi * 2) * (widget.loadingMode ? 0.025 : 0.04);
                    final fillWidth = widget.loadingMode
                        ? math.max(cupSize + 18, math.min(barW, dx + cupSize * 0.72))
                        : math.min(barW * 0.80, 176.0);

                    return Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Container(
                          height: barH,
                          decoration: BoxDecoration(
                            color: widget.loadingMode
                                ? const Color(0x1F2AB89A)
                                : const Color(0xFFE7E2E2),
                            borderRadius: BorderRadius.circular(999),
                            boxShadow: widget.loadingMode
                                ? null
                                : const [
                                    BoxShadow(
                                      color: Color(0x14000000),
                                      blurRadius: 8,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                          ),
                        ),
                        if (widget.loadingMode)
                          Container(
                            height: barH,
                            decoration: BoxDecoration(
                              color: const Color(0x14EA4C4C),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        Align(
                          alignment: widget.loadingMode ? Alignment.centerLeft : Alignment.center,
                          child: Container(
                            width: fillWidth,
                            height: barH,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF49D59D), Color(0xFF2AB89A)],
                              ),
                              borderRadius: BorderRadius.circular(999),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x332AB89A),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: dx,
                          child: Transform.rotate(
                            angle: rot,
                            child: Container(
                              width: cupSize,
                              height: cupSize,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x26000000),
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.directions_run_rounded,
                                size: widget.loadingMode ? 18 : 19,
                                color: const Color(0xFF2AB89A),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ),
        Expanded(
          child: Text(
            'present',
            textAlign: TextAlign.right,
            style: TextStyle(fontWeight: FontWeight.w900, color: rightColor),
          ),
        ),
      ],
    );
  }
}


