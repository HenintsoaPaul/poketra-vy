import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/models/expense.dart';
import '../../../../core/models/category.dart';
import '../../../../core/providers/formatter_provider.dart';
import '../providers/expense_list_provider.dart';
import '../../category/providers/categories_provider.dart';
import 'expense_form_dialog.dart';

class ExpenseListTile extends ConsumerWidget {
  final Expense expense;

  const ExpenseListTile({super.key, required this.expense});

  void _onDismissed(WidgetRef ref, BuildContext context) {
    ref.read(expenseListProvider.notifier).deleteExpense(expense.id);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Expense deleted')));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final category = categories.firstWhere(
      (c) => c.id == expense.categoryId,
      orElse: () => Category(name: 'Unknown', iconCodePoint: 0),
    );

    return Dismissible(
      key: Key(expense.id),
      direction: DismissDirection.horizontal,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      secondaryBackground: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        _onDismissed(ref, context);
      },
      confirmDismiss: (direction) async {
        return await showDialog<bool>(
          context: context,
          builder: (context) => ExpenseDeleteAlertDialog(),
        );
      },
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),

        /// Expense Category Icon
        leading: CircleAvatar(
          backgroundColor: Theme.of(
            context,
          ).primaryColor.withValues(alpha: 0.1),
          foregroundColor: Theme.of(context).primaryColor,
          child: Icon(
            IconData(category.iconCodePoint, fontFamily: 'MaterialIcons'),
            size: 20,
          ),
        ),

        /// Expense Description
        title: Text(
          expense.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
        ),

        /// Expense Category & Date
        subtitle: Row(
          children: [
            Text(
              category.name,
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
            const SizedBox(width: 8),
            Text('•', style: TextStyle(color: Colors.grey[400], fontSize: 13)),
            const SizedBox(width: 8),
            Text(
              '${expense.date.day}/${expense.date.month}/${expense.date.year}',
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
          ],
        ),

        /// Expense Amount
        trailing: Text(
          ref.watch(currencyFormatterProvider).format(expense.amount),
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        /// On Tap
        onTap: () async {
          final editedExpense = await ExpenseFormDialog.show(
            context,
            expense,
            title: 'Edit Expense',
            confirmLabel: 'Save Changes',
          );

          if (editedExpense != null) {
            await ref
                .read(expenseListProvider.notifier)
                .updateExpense(editedExpense);
          }
        },
      ),
    );
  }
}

class ExpenseDeleteAlertDialog extends StatelessWidget {
  const ExpenseDeleteAlertDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Expense'),
      content: const Text(
        'Are you sure you want to delete this expense?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
