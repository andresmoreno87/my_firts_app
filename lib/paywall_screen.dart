import 'package:flutter/material.dart';
import 'my_background.dart';
import 'my_main_tittle.dart';
import 'my_plan_selector.dart';
import 'my_feature_item.dart';
import 'my_pricing_card.dart';
import 'my_upgrade_button.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  int _selectedPricing = 1; // 0 = monthly, 1 = yearly

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: MyBackGround(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const _CloseButton(),
                const SizedBox(height: 36),
                const Center(child: MyMainTittle()),
                const SizedBox(height: 32),
                const MyPlanSelector(),
                const SizedBox(height: 30),
                const MyFeatureItem(
                  text: 'Unlimited lists and sublists (with team and guests)',
                ),
                const MyFeatureItem(
                  text: 'Talk your task with Voice AI',
                  iconType: FeatureIconType.sparkle,
                ),
                const MyFeatureItem(text: 'Access to all integrations'),
                const MyFeatureItem(text: '100MB uploads & 25GB storage'),
                const SizedBox(height: 20),
                const _WavySeparator(),
                const SizedBox(height: 24),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(color: Colors.white38, fontSize: 14, height: 1.5),
                      children: [
                        TextSpan(
                          text: 'Looking for more? If you need more for you or your team, ',
                        ),
                        TextSpan(
                          text: 'contact our team!',
                          style: TextStyle(color: Color(0xFF9B72F5)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                _PricingSection(
                  selectedPricing: _selectedPricing,
                  onPricingChanged: (index) => setState(() => _selectedPricing = index),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(
        color: Colors.white12,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.close, color: Colors.white60, size: 18),
    );
  }
}

class _WavySeparator extends StatelessWidget {
  const _WavySeparator();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      width: double.infinity,
      child: CustomPaint(painter: _WavyLinePainter()),
    );
  }
}

class _WavyLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    const waveWidth = 18.0;
    const amplitude = 5.0;
    final midY = size.height / 2;
    const wavyEnd = 0.5; // wavy portion covers 50% of width

    path.moveTo(0, midY);
    double x = 0;
    while (x < size.width * wavyEnd) {
      path.quadraticBezierTo(
        x + waveWidth / 4, midY - amplitude,
        x + waveWidth / 2, midY,
      );
      path.quadraticBezierTo(
        x + waveWidth * 3 / 4, midY + amplitude,
        x + waveWidth, midY,
      );
      x += waveWidth;
    }
    path.lineTo(size.width, midY);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WavyLinePainter oldDelegate) => false;
}

class _PricingSection extends StatelessWidget {
  const _PricingSection({
    required this.selectedPricing,
    required this.onPricingChanged,
  });

  final int selectedPricing;
  final ValueChanged<int> onPricingChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF160E22),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: MyPricingCard(
                  label: 'Monthly',
                  price: '\$29,900',
                  period: '/month',
                  selected: selectedPricing == 0,
                  onTap: () => onPricingChanged(0),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MyPricingCard(
                  label: 'Yearly',
                  badge: '-16%',
                  price: '\$299,900',
                  period: '/year',
                  selected: selectedPricing == 1,
                  onTap: () => onPricingChanged(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MyPricingCard(
                  label: 'Yearly',
                  badge: '-16%',
                  price: '\$299,900',
                  period: '/year',
                  selected: selectedPricing == 1,
                  onTap: () => onPricingChanged(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          MyUpgradeButton(onTap: () {}),
          const SizedBox(height: 14),
          const Text(
            'Restore subscription',
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),
          const SizedBox(height: 10),
          const Text(
            'Privacy Policy · Terms of Service',
            style: TextStyle(color: Colors.white30, fontSize: 12),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}
