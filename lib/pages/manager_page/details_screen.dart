import 'dart:math' as math;
import 'package:flutter/material.dart';

const Color kManagerGreen = Color(0xFF00A91F);
const Color kManagerLightGreen = Color(0xFFC9F7C9);
const Color kManagerDark = Color(0xFF14143C);
const Color kManagerSubtitle = Color(0xFF55557A);

const Color kFoodColor = Color(0xFFFF9800);
const Color kWorkColor = Color(0xFF2196F3);
const Color kTravelColor = Color(0xFF9C27B0);
const Color kOtherColor = Color(0xFF00A91F);

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({
    super.key,
    required this.totalAmount,
    required this.foodAmount,
    required this.workAmount,
    required this.travelAmount,
    required this.otherAmount,
  });

  final double foodAmount;
  final double otherAmount;
  final double workAmount;
  final double travelAmount;
  final double totalAmount;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      children: [
        _ExpenseDonutChart(
          total: totalAmount,
          food: foodAmount,
          work: workAmount,
          travel: travelAmount,
          other: otherAmount,
        ),
        const SizedBox(height: 16),
        _AmountCard(
          icon: Icons.account_balance_wallet,
          showRupeeBadge: true,
          title: 'Total Amount',
          subtitle: 'Your all expenses',
          amount: totalAmount,
        ),
        _AmountCard(
          icon: Icons.restaurant,
          title: 'Food Amount',
          subtitle: 'Food & Dining',
          amount: foodAmount,
        ),
        _AmountCard(
          icon: Icons.work,
          title: 'Work Amount',
          subtitle: 'Work Related',
          amount: workAmount,
        ),
        _AmountCard(
          icon: Icons.flight,
          title: 'Travel Amount',
          subtitle: 'Travel & Journey',
          amount: travelAmount,
        ),
        _AmountCard(
          icon: Icons.more_horiz,
          title: 'Other Amount',
          subtitle: 'Others Expenses',
          amount: otherAmount,
        ),
      ],
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.showRupeeBadge = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final double amount;
  final bool showRupeeBadge;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: kManagerLightGreen,
                child: Icon(icon, size: 26, color: const Color(0xFF008A1A)),
              ),
              if (showRupeeBadge)
                Positioned(
                  right: -3,
                  bottom: -3,
                  child: Container(
                    width: 18,
                    height: 18,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFC107),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '₹',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF008A1A),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),
          Container(width: 1, height: 40, color: Colors.grey.shade300),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kManagerDark,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    subtitle,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 13,
                      color: kManagerSubtitle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 100),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                '₹${amount.toStringAsFixed(2)}',
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF008A1A),
                ),
              ),
            ),
          ),
          const Icon(Icons.chevron_right, size: 20, color: kManagerSubtitle),
        ],
      ),
    );
  }
}

class _ExpenseDonutChart extends StatelessWidget {
  const _ExpenseDonutChart({
    required this.total,
    required this.food,
    required this.work,
    required this.travel,
    required this.other,
  });

  final double total;
  final double food;
  final double work;
  final double travel;
  final double other;

  @override
  Widget build(BuildContext context) {
    final items = [
      _ChartItem('Food', food, kFoodColor),
      _ChartItem('Work', work, kWorkColor),
      _ChartItem('Travel', travel, kTravelColor),
      _ChartItem('Other', other, kOtherColor),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            height: 150,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(150, 150),
                  painter: _DonutPainter(items, total),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(fontSize: 12, color: kManagerSubtitle),
                    ),
                    SizedBox(
                      width: 80,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '₹${total.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: kManagerDark,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: items.map((item) {
                final percent = total > 0 ? item.value / total * 100 : 0.0;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: item.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.label,
                          style: const TextStyle(
                            fontSize: 14,
                            color: kManagerDark,
                          ),
                        ),
                      ),
                      Text(
                        '${percent.toStringAsFixed(1)}%',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: kManagerDark,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartItem {
  final String label;
  final double value;
  final Color color;
  _ChartItem(this.label, this.value, this.color);
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.items, this.total);

  final List<_ChartItem> items;
  final double total;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 24.0;
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    if (total <= 0) {
      paint.color = Colors.grey.shade300;
      canvas.drawArc(rect, 0, math.pi * 2, false, paint);
      return;
    }

    double startAngle = -math.pi / 2;
    for (final item in items) {
      if (item.value <= 0) continue;
      final sweep = item.value / total * math.pi * 2;
      paint.color = item.color;
      canvas.drawArc(rect, startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) => true;
}
