import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/budget.dart';
import '../providers/budget_provider.dart';

class AddBudgetDialog extends ConsumerStatefulWidget {
  final Budget? budget;

  const AddBudgetDialog({super.key, this.budget});

  @override
  ConsumerState<AddBudgetDialog> createState() => _AddBudgetDialogState();
}

class _AddBudgetDialogState extends ConsumerState<AddBudgetDialog> {
  final _formKey = GlobalKey<FormState>();
  final _categoryController = TextEditingController();
  final _amountController = TextEditingController();
  final _thresholdController = TextEditingController();

  BudgetPeriod _selectedPeriod = BudgetPeriod.monthly;
  bool _alertEnabled = true;

  @override
  void initState() {
    super.initState();
    if (widget.budget != null) {
      _categoryController.text = widget.budget!.categoryName;
      _amountController.text = widget.budget!.allocatedAmount.toString();
      _thresholdController.text =
          (widget.budget!.alertThreshold * 100).toString();
      _selectedPeriod = widget.budget!.period;
      _alertEnabled = widget.budget!.alertEnabled;
    } else {
      _thresholdController.text = '80'; // Default 80%
    }
  }

  @override
  void dispose() {
    _categoryController.dispose();
    _amountController.dispose();
    _thresholdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.budget == null ? 'Add Budget' : 'Edit Budget'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Category Name',
                  hintText: 'e.g., Food, Transportation',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a category name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: 'Budget Amount',
                  hintText: '0.00',
                  border: OutlineInputBorder(),
                  prefixText: '\$ ',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<BudgetPeriod>(
                value: _selectedPeriod,
                decoration: const InputDecoration(
                  labelText: 'Budget Period',
                  border: OutlineInputBorder(),
                ),
                items: BudgetPeriod.values.map((period) {
                  return DropdownMenuItem(
                    value: period,
                    child: Text(_getPeriodDisplayName(period)),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedPeriod = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Enable Alerts'),
                subtitle:
                    const Text('Get notified when approaching budget limit'),
                value: _alertEnabled,
                onChanged: (value) {
                  setState(() {
                    _alertEnabled = value;
                  });
                },
              ),
              if (_alertEnabled) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _thresholdController,
                  decoration: const InputDecoration(
                    labelText: 'Alert Threshold (%)',
                    hintText: '80',
                    border: OutlineInputBorder(),
                    suffixText: '%',
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a threshold';
                    }
                    final threshold = double.tryParse(value);
                    if (threshold == null ||
                        threshold <= 0 ||
                        threshold > 100) {
                      return 'Please enter a value between 1-100';
                    }
                    return null;
                  },
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saveBudget,
          child: Text(widget.budget == null ? 'Add' : 'Update'),
        ),
      ],
    );
  }

  String _getPeriodDisplayName(BudgetPeriod period) {
    switch (period) {
      case BudgetPeriod.weekly:
        return 'Weekly';
      case BudgetPeriod.monthly:
        return 'Monthly';
      case BudgetPeriod.yearly:
        return 'Yearly';
    }
  }

  DateTime _getStartDate(BudgetPeriod period) {
    final now = DateTime.now();
    switch (period) {
      case BudgetPeriod.weekly:
        return now.subtract(Duration(days: now.weekday - 1));
      case BudgetPeriod.monthly:
        return DateTime(now.year, now.month, 1);
      case BudgetPeriod.yearly:
        return DateTime(now.year, 1, 1);
    }
  }

  DateTime _getEndDate(BudgetPeriod period) {
    final startDate = _getStartDate(period);
    switch (period) {
      case BudgetPeriod.weekly:
        return startDate.add(const Duration(days: 6));
      case BudgetPeriod.monthly:
        return DateTime(startDate.year, startDate.month + 1, 0);
      case BudgetPeriod.yearly:
        return DateTime(startDate.year, 12, 31);
    }
  }

  void _saveBudget() {
    if (!_formKey.currentState!.validate()) return;

    final amount = double.parse(_amountController.text);
    final threshold =
        _alertEnabled ? double.parse(_thresholdController.text) / 100 : 0.8;

    final budget = Budget(
      id: widget.budget?.id,
      categoryId: widget.budget?.categoryId ??
          _categoryController.text.toLowerCase().replaceAll(' ', '_'),
      categoryName: _categoryController.text.trim(),
      allocatedAmount: amount,
      spentAmount: widget.budget?.spentAmount ?? 0.0,
      period: _selectedPeriod,
      startDate: _getStartDate(_selectedPeriod),
      endDate: _getEndDate(_selectedPeriod),
      alertEnabled: _alertEnabled,
      alertThreshold: threshold,
    );

    if (widget.budget == null) {
      ref.read(budgetsProvider.notifier).addBudget(budget);
    } else {
      ref.read(budgetsProvider.notifier).updateBudget(budget);
    }

    Navigator.of(context).pop();
  }
}
