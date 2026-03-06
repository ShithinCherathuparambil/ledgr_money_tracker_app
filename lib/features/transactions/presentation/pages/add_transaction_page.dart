import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/transaction_entity.dart';
import '../providers/transactions_provider.dart';

class AddTransactionPage extends ConsumerStatefulWidget {
  static const route = '/add-transaction';
  const AddTransactionPage({super.key});

  @override
  ConsumerState<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends ConsumerState<AddTransactionPage> {
  final TextEditingController _amountController = TextEditingController(
    text: '0',
  );
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  String _transactionType = 'expense';
  String _selectedCategory = 'Food';
  DateTime _selectedDate = DateTime.now();

  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Food',
      'icon': Icons.restaurant,
      'color': Color(0xFFBC6C25),
    }, // Coffee Brown
    {
      'name': 'Shopping',
      'icon': Icons.shopping_bag,
      'color': Color(0xFFDDA15E),
    }, // Sandy
    {
      'name': 'Transport',
      'icon': Icons.directions_bus,
      'color': Color(0xFF415A77),
    }, // Slate Blue
    {
      'name': 'Health',
      'icon': Icons.medical_services,
      'color': Color(0xFFBC4749),
    }, // Rusty Red
    {
      'name': 'Job',
      'icon': Icons.work,
      'color': Color(0xFF6B994E),
    }, // Forest Green
    {
      'name': 'Gift',
      'icon': Icons.card_giftcard,
      'color': Color(0xFF52796F),
    }, // Sage
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _onNumberPressed(String value) {
    setState(() {
      if (_amountController.text == '0') {
        _amountController.text = value;
      } else {
        _amountController.text += value;
      }
    });
  }

  void _onBackspace() {
    setState(() {
      if (_amountController.text.length > 1) {
        _amountController.text = _amountController.text.substring(
          0,
          _amountController.text.length - 1,
        );
      } else {
        _amountController.text = '0';
      }
    });
  }

  Future<void> _saveTransaction() async {
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter a title')));
      return;
    }

    final amount = double.tryParse(_amountController.text) ?? 0;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    final transaction = TransactionEntity()
      ..title = _titleController.text
      ..amount = amount
      ..type = _transactionType
      ..categoryName = _selectedCategory
      ..date = _selectedDate
      ..note = _noteController.text;

    await ref.read(transactionRepositoryProvider).addTransaction(transaction);

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add Transaction',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  // Type Switcher
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _TypeButton(
                            label: 'Expense',
                            isSelected: _transactionType == 'expense',
                            onTap: () =>
                                setState(() => _transactionType = 'expense'),
                            color: AppColors.error,
                          ),
                        ),
                        Expanded(
                          child: _TypeButton(
                            label: 'Income',
                            isSelected: _transactionType == 'income',
                            onTap: () =>
                                setState(() => _transactionType = 'income'),
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),

                  // Amount Display
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'How much?',
                          style: TextStyle(
                            color: AppColors.textTertiary,
                            fontSize: 16.sp,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 8.h),
                              child: Text(
                                '₹',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              _amountController.text,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 48.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),

                  // Input Fields
                  _InputField(
                    controller: _titleController,
                    hint: 'What was this for?',
                    icon: Icons.edit_outlined,
                  ),
                  SizedBox(height: 16.h),

                  // Category Picker
                  Text(
                    'Category',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  SizedBox(
                    height: 50.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final cat = _categories[index];
                        final isSelected = _selectedCategory == cat['name'];
                        return Padding(
                          padding: EdgeInsets.only(right: 12.w),
                          child: InkWell(
                            onTap: () => setState(
                              () => _selectedCategory = cat['name'] as String,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? cat['color']
                                    : AppColors.surface,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.transparent
                                      : Colors.white10,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    cat['icon'] as IconData,
                                    color: isSelected
                                        ? Colors.white
                                        : cat['color'] as Color,
                                    size: 18.w,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    cat['name'] as String,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.white70,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 24.h),

                  // Date & Note
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: _selectedDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now(),
                            );
                            if (date != null) {
                              setState(() => _selectedDate = date);
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(color: Colors.white10),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today,
                                  color: AppColors.primary,
                                  size: 20,
                                ),
                                SizedBox(width: 12.w),
                                Text(
                                  DateFormat(
                                    'dd MMM, yyyy',
                                  ).format(_selectedDate),
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),

          // Custom Number Pad & Save Button
          Container(
            padding: EdgeInsets.fromLTRB(
              24.w,
              20.h,
              24.w,
              MediaQuery.of(context).padding.bottom + 20.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.r),
                topRight: Radius.circular(32.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (MediaQuery.of(context).viewInsets.bottom == 0) ...[
                  _NumericPad(
                    onNumberPressed: _onNumberPressed,
                    onBackspace: _onBackspace,
                  ),
                  SizedBox(height: 24.h),
                ],
                SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: ElevatedButton(
                    onPressed: _saveTransaction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Save Transaction',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;

  const _TypeButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
          border: isSelected
              ? Border.all(color: color.withValues(alpha: 0.5))
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? color : AppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          icon: Icon(icon, color: AppColors.textTertiary, size: 20),
          hintText: hint,
          hintStyle: TextStyle(color: AppColors.textTertiary),
          border: InputBorder.none,
        ),
      ),
    );
  }
}

class _NumericPad extends StatelessWidget {
  final Function(String) onNumberPressed;
  final VoidCallback onBackspace;

  const _NumericPad({required this.onNumberPressed, required this.onBackspace});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NumberButton(text: '1', onTap: () => onNumberPressed('1')),
            _NumberButton(text: '2', onTap: () => onNumberPressed('2')),
            _NumberButton(text: '3', onTap: () => onNumberPressed('3')),
          ],
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NumberButton(text: '4', onTap: () => onNumberPressed('4')),
            _NumberButton(text: '5', onTap: () => onNumberPressed('5')),
            _NumberButton(text: '6', onTap: () => onNumberPressed('6')),
          ],
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NumberButton(text: '7', onTap: () => onNumberPressed('7')),
            _NumberButton(text: '8', onTap: () => onNumberPressed('8')),
            _NumberButton(text: '9', onTap: () => onNumberPressed('9')),
          ],
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NumberButton(text: '.', onTap: () => onNumberPressed('.')),
            _NumberButton(text: '0', onTap: () => onNumberPressed('0')),
            _NumberButton(
              icon: Icons.backspace_outlined,
              onTap: onBackspace,
              isIcon: true,
            ),
          ],
        ),
      ],
    );
  }
}

class _NumberButton extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final VoidCallback onTap;
  final bool isIcon;

  const _NumberButton({
    this.text,
    this.icon,
    required this.onTap,
    this.isIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: SizedBox(
        width: 80.w,
        height: 60.h,
        child: Center(
          child: isIcon
              ? Icon(icon, color: Colors.white, size: 24.w)
              : Text(
                  text!,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}
