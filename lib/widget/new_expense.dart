import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:third_projects/dialogs_box/expense_dialogs/invalid_input_dialog.dart';
import 'package:third_projects/models/expense.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

final formatter = DateFormat.yMd();

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});
  final void Function(Expense expense) onAddExpense;

  @override
  State<StatefulWidget> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedcategory = Category.other;

  static const Color _kFieldFill = Color(0xFFF6F8F7);
  static const Color _kFieldBorder = Color(0xFFE0E7E2);

  Future<void> _presentDate() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month - 1, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: firstDate,
      lastDate: now,
    );
    if (pickedDate == null) return;
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void _submitExpenseData() {
    final enteredAmount = double.tryParse(_amountController.text);
    final amountIsInvalid = enteredAmount == null || enteredAmount <= 0;
    if (_titleController.text.trim().isEmpty ||
        amountIsInvalid ||
        _selectedDate == null) {
      showInvalidInputDialog(context);
      return;
    }

    widget.onAddExpense(
      Expense(
        title: _titleController.text,
        amount: enteredAmount,
        date: _selectedDate!,
        category: _selectedcategory,
      ),
    );
    Navigator.pop(context);
  }

  InputDecoration _fieldDecoration({
    required String hintText,
    String? prefixText,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: kManagerSubtitle, fontSize: 15),
      prefixText: prefixText,
      prefixStyle: const TextStyle(
        color: kManagerDark,
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
      filled: true,
      fillColor: _kFieldFill,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border(_kFieldBorder),
      enabledBorder: border(_kFieldBorder),
      focusedBorder: border(kManagerGreen, 1.5),
    );
  }

  BoxDecoration _pickerBoxDecoration() {
    return BoxDecoration(
      color: _kFieldFill,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: _kFieldBorder),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kManagerGreen,
        toolbarHeight: 92,
        titleSpacing: 16,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        ),
        title: Row(
          children: [
            Material(
              color: kManagerLightGreen,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(
                    Icons.arrow_back,
                    color: kManagerGreen,
                    size: 22,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            const Text(
              'Add Expense',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldHeader(
                      badgeText: 'T',
                      label: 'Title',
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _titleController,
                      maxLength: 50,
                      textInputAction: TextInputAction.next,
                      style: const TextStyle(color: kManagerDark, fontSize: 15),
                      cursorColor: kManagerGreen,
                      decoration: _fieldDecoration(
                        hintText: 'Enter expense title...',
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const _FieldHeader(
                                icon: Icons.savings_rounded,
                                label: 'Amount',
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _amountController,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                style: const TextStyle(
                                  color: kManagerDark,
                                  fontSize: 15,
                                ),
                                cursorColor: kManagerGreen,
                                decoration: _fieldDecoration(
                                  hintText: 'Enter amount...',
                                  prefixText: '₹ ',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const _FieldHeader(
                                icon: Icons.calendar_today_rounded,
                                label: 'Selected Date',
                              ),
                              const SizedBox(height: 10),
                              Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: _presentDate,
                                  borderRadius: BorderRadius.circular(18),
                                  child: Ink(
                                    height: 50,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                    decoration: _pickerBoxDecoration(),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            _selectedDate == null
                                                ? 'Select Date'
                                                : formatter.format(
                                                    _selectedDate!,
                                                  ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: _selectedDate == null
                                                  ? kManagerSubtitle
                                                  : kManagerDark,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.calendar_month_rounded,
                                          size: 20,
                                          color: kManagerSubtitle,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const _FieldHeader(
                      icon: Icons.grid_view_rounded,
                      label: 'Category',
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: _pickerBoxDecoration(),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<Category>(
                          value: _selectedcategory,
                          isExpanded: true,
                          dropdownColor: Colors.white,
                          icon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: kManagerDark,
                          ),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: kManagerDark,
                          ),
                          items: Category.values
                              .map(
                                (category) => DropdownMenuItem(
                                  value: category,
                                  child: Text(category.name.toUpperCase()),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() {
                              _selectedcategory = value;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: kManagerGreen,
                          side: const BorderSide(
                            color: kManagerGreen,
                            width: 1.4,
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _submitExpenseData,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kManagerGreen,
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.save_rounded, size: 20),
                        label: const Text(
                          'Save Expense',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldHeader extends StatelessWidget {
  const _FieldHeader({
    this.icon,
    this.badgeText,
    required this.label,
  });

  final IconData? icon;
  final String? badgeText;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 17,
          backgroundColor: kManagerLightGreen.withValues(alpha: 0.7),
          child: badgeText != null
              ? Container(
                  width: 18,
                  height: 18,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: kManagerGreen, width: 1.6),
                  ),
                  child: Text(
                    badgeText!,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: kManagerGreen,
                      height: 1,
                    ),
                  ),
                )
              : Icon(icon, size: 18, color: kManagerGreen),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: kManagerDark,
            ),
          ),
        ),
      ],
    );
  }
}
