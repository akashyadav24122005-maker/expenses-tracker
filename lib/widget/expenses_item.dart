import 'package:flutter/material.dart';
import 'package:third_projects/models/expense.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

class ExpensesItem extends StatelessWidget {
  const ExpensesItem(this.expense, {super.key});
  final Expense expense;

  String get _categoryName {
    switch (expense.category) {
      case Category.food:
        return 'Food & Dining';
      case Category.work:
        return 'Work Related';
      case Category.travel:
        return 'Travel & Journey';
      default:
        return 'Other Expenses';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 6, 14, 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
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
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: kManagerLightGreen,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              categoryIcons[expense.category]!,
              color: kManagerGreen,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          Container(width: 1, height: 48, color: kManagerGreen),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kManagerGreen,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$_categoryName • ${expense.formattedDate}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, color: kManagerSubtitle),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 110),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'Rs:${expense.amount.toStringAsFixed(2)}',
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: kManagerGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
