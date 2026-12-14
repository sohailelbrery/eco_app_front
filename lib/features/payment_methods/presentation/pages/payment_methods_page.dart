import 'dart:math' as math;

import 'package:eco_app_front/app/widgets/app_bottom_bar.dart';
import 'package:eco_app_front/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class PaymentMethodsPage extends StatefulWidget {
  final VoidCallback openServices;
  final VoidCallback openSettings;

  final VoidCallback onBack;

  const PaymentMethodsPage({
    super.key,
    required this.openServices,
    required this.openSettings,
    required this.onBack,
  });

  @override
  State<PaymentMethodsPage> createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<PaymentMethodsPage> {
  int _selected = 0;

  void _handleBack(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
      return;
    }

    widget.onBack();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final topSafe = MediaQuery.of(context).padding.top;
    const headerHeight = 220.0;
    const topPadding = 14.0;
    const headerRowHeight = 44.0;
    const headerRowGap = 20.0;
    final headerSpacer = math.max(
      0.0,
      headerHeight - (topSafe + topPadding + headerRowHeight + headerRowGap),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: headerHeight,
            child: Image(
              image: AssetImage('assets/images/header_wave.png'),
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                18,
                topPadding,
                18,
                AppBottomBar.barHeight(context) + 18,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      _circleIcon(
                        icon: Icons.arrow_back_ios_new_rounded,
                        onTap: () => _handleBack(context),
                      ),
                      const Spacer(),
                      Text(
                        t.paymentMethods.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const Spacer(),
                      _circleIcon(
                        icon: Icons.more_horiz_rounded,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(height: headerSpacer),

                  _pillRow(
                    leftText: t.services,
                    leftTap: widget.openServices,
                    rightText: t.settings,
                    rightTap: widget.openSettings,
                  ),
                  const SizedBox(height: 18),

                  _methodCard(
                    index: 0,
                    title: 'Cash',
                    subtitle: 'Pay on pickup',
                    leading: Icons.payments_outlined,
                  ),
                  const SizedBox(height: 14),
                  _methodCard(
                    index: 1,
                    title: 'Visa / MasterCard',
                    subtitle: '**** 4242',
                    leading: Icons.credit_card_rounded,
                  ),
                  const SizedBox(height: 14),
                  _methodCard(
                    index: 2,
                    title: 'Wallet',
                    subtitle: 'Mobile wallet',
                    leading: Icons.account_balance_wallet_outlined,
                  ),

                  const SizedBox(height: 22),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2AB89A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Add payment method',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF2AB89A), width: 1.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF2AB89A),
                        ),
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

  Widget _methodCard({
    required int index,
    required String title,
    required String subtitle,
    required IconData leading,
  }) {
    final active = _selected == index;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => setState(() => _selected = index),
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
          border: Border.all(
            color: active ? const Color(0xFF2AB89A) : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFEFF7F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(leading, color: const Color(0xFF2BB39E)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: active ? const Color(0xFF2AB89A) : Colors.black26,
                  width: 2,
                ),
              ),
              child: active
                  ? const Center(
                child: Icon(Icons.circle, size: 10, color: Color(0xFF2AB89A)),
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  static Widget _pillRow({
    required String leftText,
    required VoidCallback leftTap,
    required String rightText,
    required VoidCallback rightTap,
  }) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: leftTap,
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFE9F6F2),
                borderRadius: BorderRadius.circular(22),
              ),
              alignment: Alignment.center,
              child: Text(leftText, style: const TextStyle(fontWeight: FontWeight.w900)),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: rightTap,
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFE9F6F2),
                borderRadius: BorderRadius.circular(22),
              ),
              alignment: Alignment.center,
              child: Text(rightText, style: const TextStyle(fontWeight: FontWeight.w900)),
            ),
          ),
        ),
      ],
    );
  }

  static Widget _circleIcon({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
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
