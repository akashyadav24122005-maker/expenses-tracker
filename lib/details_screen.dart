import 'package:flutter/material.dart';

const Color kManagerGreen = Color(0xFF00A91F);
const Color kManagerLightGreen = Color(0xFFC9F7C9);
const Color kManagerDark = Color(0xFF14143C);
const Color kManagerSubtitle = Color(0xFF55557A);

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
            color: Colors.black.withOpacity(0.10),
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
